Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536751;
	b=r9TVayHG0bGV7jlxGgkquyqaMGpN2cppDyOaeemUTlDfa/vmNv+EfujQAJtlSTKW+UhY
	 v0K50zw7DhQnZd3uOtR40aMimn8wDjo3py4RcbbaXgEEcMvIaS2wW6Wa4xEYgF1KvbvnZ
	 soxPGY63SomJvj4EntvIcmK1y7z/NH/jr4d1c7enVfAk4DrKhbnl8FSTHAcHXruWgElSO
	 Uz/GcgkR0YCgPFUbRWod4Ud8skhNwtARLZWCrOU6/SezcOeuXDR2KS6voWUkD9xdAfOlz
	 r6lvcRK/PQwI62c7OGUVOC3ThMLB4kbWao2EIuuxot7NAPP+3M11Oi1zVVRvUFwK+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
	b=VwpWfbmj+z+ep40/1+rUYgHh4v1aYte7004SDo5kM18JVBrUfLk9TXLKh7lEQ7pWbyPv
	 W//3BotPMKUx6HkgsBNAlzt1yIlIMFG1oOroJXdTM6aRRwWi2LS1vXNl4G02e3BQiVmeF
	 bpd7KEMMO3p7agWL9KJ2A+I0t2UIralTGUDDX7EzxIbCXpPW0wfmmzgQsvlE6zjpEbKHn
	 BR5EvkXcofzg3pgNf5RYS7ASW+p98Kdnpgv7Sw4PlS0aZjb3zUtcSZ1aFXyqxNrLPUcQY
	 8W8RyK5ibKOZ/EDmqYidi92sgHwn0dNO1XfqU5cD+nXU9FMDNNHlqYbXrlWCHpL6wXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572D1606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572D1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbM2h392702
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=XG8IzPU9ev5DQfCt
	iD/OrGC9ePSTeGopC7irIX+WNx80qsDuX639cEFNeV0B18WFYphBAQl586pPKFkw
	icXQWKO8U27rtiHti3NPidvFIDrfFxpXprGq8IeVUNfZG8B8u4ECmBSJ6ovEIk3a
	IJvIpvmydMS++2jYhJDPsOH2oAAk6Au1a8S2hT0bzU+RSrdTlk4hRW6o0SBp5M/o
	Pw5ppPShZ/q8YDVaIeFwUMw4/8w+UCbm4RZZDiTmp0NY8C3CjSkLXG+KxqMtLNMc
	LfjCnVedrQXyq1xN6Oy3inHBMmzPcqTjazv6W164Refb5ZgekF/aZYCjwohC4Ncc
	ZihGWQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so255382885a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536749; x=1798141549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=dx+Qh5covZYNObEphC4OCC/AcsRXWrhCcMyqBLrsOMeYeE2zRKi0ldeg+gnwW/vBpV
         MJWnWhefcUK+IrJkrRMiaWtXTyfhTKkkWwPEjkhnhSKFaZsVj2xYvIuly8m1qM0ly3+3
         SpSdnJ0Jv9Ho5oyarfuLSLPJ8aFlYOKtFzHMuNky7q200uZxI32wKipA851BpHnvFOg2
         mH7cIZmXhRbmm4oPmJpi0ByysXgZMZO5JnvCL2dv4spa3avyLH0ugEXU9KOB1ESLXVCw
         nOGGtFrjdYgF55z67LQtB5w4LJraKjt6+XhzQ5z3JizqGBMZNf3Cq1HAU/ko4hK4zUq9
         S8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536749; x=1798141549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=HD7T/T2/I+PpX8J+lnu5zrEgJhfB5chOxUN72PdZDNCTkR/PyC0eDw7DyA6gsVLhDe
         kbJ2DnTYwKldJDYZzLQOMq6wWGPoeRJnp8/XFFzURWrKCfY/IZ5vHvUxl5DouvYpF2un
         bVvi63N48xdWtlOXQnC3PnwYPVgZFKnX1L7K+rndoTRXMbwKRx5RFTwwXwtD/7Z8Ytma
         kP8nTn30awXa8vSKNWrkAEeLR08ZwoYoCqFz9LFJ0kPRBqNC1zQ0y/9nSMJsKLgXj9O3
         6XdV/NHI5H8MBRwDUZgvDKcpe4uINbY5oObFChUgVkWO0os2Nh7ExH2C+ADBTGPmVWGT
         KZkA==
X-Forwarded-Encrypted: i=1; AL+hErFPs2tfKsaJP6alinyZYCh4pfrs/XAyXcPXn5kiuinWJp7E08Pandkm7AYsJwC1D0iB5Fm8Vlue7tDiyEh6@vger.kernel.org
X-Gm-Message-State: AB4q+uFSVKyDVd7xqhDGWbKY3CcaUTkxTUY9gTTzhKyV0w/fEqHHflyU
	xJoP6nUWKWQSKKl1Csh5LtVpX85aJY8nQ0TBORLjOZzu/jy8KiH4+BA38M4wbt4hwk5GlIEDFPs
	a+rH1tLlPNTD4lDs6K6xPE4LR2LeXBaVOyA62a16twkeAf7wnxh4yMgaDurxROzjBr2IY
X-Gm-Gg: AZFdTZfDleSXWMNIwOHi9QMqSQQkM92bhK2nQTsZ8vLWxDo3cs2W0OZigdR2bpV4laT
	Gel0IRj8T0h6FZibwbCFDf/LSd7zDU34V9kyu0M/uv/B54A19ss3M3LDepBqTimk3Ix6r5DrOuf
	z+fAh+nbe/hKAguMhsinjMfWhgTG9CAPMbYLBWmxmOnpL6QAd/iENAF2eNdIbCKgp6Ezj0oyptW
	/W/zijpF5s/uBl4+nzcAABDMrTszutxYFJXeX2/C5jDT6Q03Yj2nKmRi1rdLDGPgTODZ8KDwu/B
	C2MKE776XZP0PvGcVTb/thF6Y6BrhgSCdlj3n4Y48IqQZqJ1OIY9Q2xudNOCARmzIwI/lVgzsQe
	igxEZlWXlpoaSNyInhwXODNmN4ftVA7C6Y7XfD6zfeodPD5q5B4I3MAL/7e7NOt/uyXdGAnWlCf
	9mNi10nTUzGGP4PGxkMAktcEuozrmfRM+uvFUjom5GoGkKhilNjqw93PpdahHlwhAyhBr78dbh
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418822985a.43.1797536749212;
        Thu, 17 Dec 2026 11:45:49 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418816885a.43.1797536748557;
        Thu, 17 Dec 2026 11:45:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:33 +0200
Subject: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym/dcc+rWMp58cOVAKedM0VthWj0XtcQ4l6dOgRtkqQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfCFsqhL2/yO79qV0bdHhCecUHUWKrjp+Wp
 JK7V3UyobiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1aTGCACmU8h6fJy5iYMeyEm9mUKjHZ2FdztKSCxte0lVUMelTnhRPOh/V3CBUB6oxh3+WdL/+Gc
 T9wJ4WyUgYxRDfNpYwKDqnxD56nA46fwfQz43y1uP9tUDJIUcAloMcLs1Daxt9BtZ5A4Z/GGNyZ
 OmYVJlMGBjR4XowCaya7IIwiEV3yaEqlAzlF17S5b/YfJ7hLQutQiS/ga7zH5RT37jlZ2dGvyN7
 7BFkl+5DzQirLxFq/raG4JyMh/31bvAosS8Qf2Om/7HPgnsiPZG+as2Slgfn/ecRusfvaCaMBZY
 FKFohAdfdedFxagorvcZT9OFVEsmRJgGmVJaQb5MYZ662aND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: e7VTfOJy9jVnV0ZhOWDM_mE3uHT-Tlzf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX2kbDTE4v1VlP
 HfqWBU/3a524evweRpljAol+bkPOg2QrzvVcGGPDuMd2J+ZQFlHE6eKs5sYHo7a4ttjnMBhXkl6
 fmNfay2yXI9aiDhoapFFKdScAMQ4QQ+JzCNbi+FE0bhYkI+Bh1PsCxQpOyQsrtcNssvxSAPWFpB
 mZw7PNkkPaIn9txuzibe4mS2wEjkPecyle/e1rJq3zojCDKJKSWqBEEsDzdkVNdFVycGOyZms3R
 Z3VvwbEGwds9xGGNKItFsUlzszwXecW4F+QxKCZAtPO2dU/ZjilaXmoBKJhLCTk15EzmVPTX8AN
 NtkLmzbfM4GAcXvZez0Mk2fBYxk7Evcq6bojm3FrOGABINW6feAo76rab4zWqeg4Y6C/CMaHGnO
 4suALcmij0VRWx+toAWwKc5DhChvGycxrcFf39uH6PNLv7yxV9d+qaJJRDZ1xt+Qj8FR880p9Sg
 6mynf8NOy5nGVqOaQbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX/ukVOcOswJGS
 tJ76vW5ELF4W4z0AKYUVMEEwEaTVZ/EkL1bPyc6WkVBFunpQ1ACWIAMlyaZNhkYSy0Nw2V0T3ri
 TccSIfuWV1cC5+q1/uCJkyBVdYJi644=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243bed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: e7VTfOJy9jVnV0ZhOWDM_mE3uHT-Tlzf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Enable the SLPI on Primus. It needs a memory carveout, but the firmware
is relocatable and the Windows packages only ask for a 20 MiB region
with 1 MiB alignment, so place it in the free space after the GPU
region.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

