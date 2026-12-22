Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953452;
	b=lr+cICc/DEnf/DAJH1xTMbpJcmNxToQdciPPPO2UMgMoCFOl8mtWVsW90YL6cDYpvshr
	 pbLV6G+qIfNBRAIqpauxwRtlzVyMe0L0betlA6y8BLurQPO+Tk1Deiy9V2Oq3vgDc5wv0
	 r2jsJS+f5FCqvkqOI3ZQRbrSExRklxi4RrDrD7R+j3kyPjxyfPogaa5HjxHcZ4FNdS42d
	 CqGcPeg/B6jgKWGgKc6jDyO4EcOfuqbparLgVW2CwD+qNTOiqJeW8o3qyN4h6bXZBxrRh
	 n/NX3bWyhIBy0RriMVGqLdXdV2bm9NGLWaKicyaIt2SNLC/PaS+aBATWvKxOk01tnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
	b=jtoZCa7vszNKtTBKEBVnrAtWgwEsT7oKJdEX40yMprvb0co8LRoj7Mc5i07/BRrWocUe
	 vWARNmGAWMyxLeoiewWG+oUadJaqwDLHsz6posv3cDT7RPi859WIo9qdJBGrEgSZcGgIq
	 tG2CpTD6nL3w2ynUkmFRY0urOVdpDwOq6cK6wJQJdLk/uM1MbgdWT+F8hhUtpS9kqcMSt
	 88ahXQ5hi+n2TBe0ojv7pZesweBKPn0n7pONdvQcxPFO+O8nEAOV93T7OLIGsdGyVdEP+
	 tRWnqYWP5s2f64oP7il/wteFuUcPWPs7U9Q0kgPBR/5NP2PTRwtcdEn8P5gpFF/v/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/M9ls8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDEC606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDEC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/M9ls8L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMwp1773681
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1iCJli4tZnCn7IQ8xSHwyS
	7xFENtXC9kt71mYl+yJ7M=; b=FLka3GKhBv0KiMTSAj6Y66rx3y+lX2YwevhSmS
	kdERDOKQxibwFOAd3lczinHVKpJL0I/na4laYxHR3MsMDWj0zdjp5gXunD4CAOtY
	FAbBQOu3ESeb5L11LpV/DTnih2+sefS86nWRDiQ1v2ewaGVFz2ZaNPthlLQu+qWU
	AyfPbJ6iM1Vag9Lso9AFLf+ej0ZxVjAO6W1kKKZPghn5GsC5bBjaLgwpC8BHSYiP
	6l1n8ajGwCWOeZYUA9hWeWhw+cxE6aayMUeg8dBIZayUuyfXhZvhLixOSJrkKC+1
	7t/HoZu9FcIBmW7IgVaRJpZbD7RFN5meeD/TpPO3mtjgz3Pg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr9yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bdee091feso1128648d50.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797953444; x=1798558244; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=E/M9ls8L1EFfE2PKDt5FdiZG4B4tQCa6oRrIIhU7HMRcfnfrhRbtXVUOLAGXTA2EOn
         yKQSC2VuKNDx+pk34ksms2/1PNHOCeKjEXUQiaLjcgMBF6U2lRtYbNUopyuAutqfOqxB
         8bRSrDhJWE1cwi7NVCnkpyL1uKKsHn/yKQh6xFt1vQ/Mf7A2dS9Fk5k710CSXdI0cbjT
         M1uqOddoGSz1pplD39UoFueD6LWzUI4iioBv1Vd52HdQB4n352oFIuJd5kC5ZB332qi5
         oJrc5lGYyk1hxupoyEVYVYSS/stDzOfLX0c2SraBTASuCwRdaGHKJkNQOqLS1d+pKQT5
         gQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953444; x=1798558244;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=HbHsMBZf8jCCqZSnA/+VSNZwpkMCKLdjAqW35S7lhXpB0Qq+RhD7BHvBe5tyzPpSni
         jdk96VqQVRcK2UxMAQC/SoKUwNjv4OeUvnMI/mGSQk1Mpbvim850niXRPyrP4sErwz70
         LKQP4p0HybWFnoGpF+4r9KUXVS+Flty8O5cE/wqcELp8cMQSV4VONzaUGs4SiJcRbqai
         Aue5Clm35cojjNqFCNT3lS0N9JWTkFwTssgPU77V3XQv/OP4zho4ON343LwkM1Dyer1H
         mfHzuYfBvq/sVfkmrYST9Gad85eRLAGT1tcyX4g5SZcAES9hTPjdlr9FSJY0ZfrEK/d8
         EWaQ==
X-Forwarded-Encrypted: i=1; AL+hErHeaBMNu28o7UkGJC1aTmjy3NWoDerYdgh6OpSPe0f5e0g7tU2UHkWILQuWylHcIr2WKdZqTGUwHRjuK+g8@vger.kernel.org
X-Gm-Message-State: AB4q+uEgI9RYkdjhGRD3Q48x/qYeIBuSZV/A6w3pXu9D/NYf8s1SixCW
	7VNP/ke4kmoJkxZqEiz4Lcb2Qmk0ry4fDmJUC6fRj/X8YrwTCTo9OIxj3pPjUTGQg8ah1SRcQrP
	405w/avxGHthz887qGhCXT0GH6iXtLK6g15xNcwkN0F2uvE/egfr8PPP/eUXAFcC2FakO7hBGHK
	zW
X-Gm-Gg: AZFdTZeVQdFXIaS/Btnj0b/zTIjyz5tF+mmebFpvLF3nX1Korbqpiduyc6oYBmBaSyn
	H0xxIob8SGO08Oxiii2utyOSlZIVFsKpgXFnL3eMcNWms2pURO2exdsFt/dGjffVUVJMwbj+ah7
	Pdj8vFssPn35xi29v0jD/6H1fpbrkazr1i843fij3anSUFA+ZxvLfaapcWEmsBC4loVtHyh2tep
	dnQaWbro7ED2+o2kGVSgnnbI9UpSkgxOsKd1oi4dYXFeR4YziCe+aRe/VLTHW89a/AR36NHUX9/
	n92s6h7ycffdbFkDBYBAQyVN90RUh/6Hu8COInSsUdtHoZ+5OI/3wgD39lzC6g+oNZGOmhbWdRu
	BR36KEascLjLOYQoCz+/OJPfM5WDhZUbjXF6Fd0mXq0nbro6jBipQ/SVBiK2nOmiZR6/EPziEHX
	Lviv5/1O63ioIwqNz4c7nJWQgF+VMYWYEtecjS71rBHb19PLUgKwrIhyg=
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620705d50.58.1797953443588;
        Tue, 22 Dec 2026 07:30:43 -0800 (PST)
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620699d50.58.1797953442994;
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm3305879d50.19.2026.12.22.07.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Date: Tue, 22 Dec 2026 10:30:41 -0500
Message-ID: <179795344121.59411.1885552752422548633@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: w_nV6rP1WhlO5ZPD560QDJmTay16Ac6j
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a97a4 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: w_nV6rP1WhlO5ZPD560QDJmTay16Ac6j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX7AxWzDc2zwjk
 xkstTExdj5U7txY92biqtiCAUgkPfX9kpLzCaf3FBWgH4gksM9dEyuooOSdmQFysXyvDeQ1A4Jg
 1wFHRVIa5uy/Ke0saFg2ohaJJ6/8rIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX4HsB5Yl60XHi
 KpT5Xaric2vSBpYcSTXzhqpX5BepOC2l7Cipei7hVwFJOlthyuE2wrB2GTjEVEUV4G0j5hPYpOq
 AzTYrrOxCpbZoosM+X2SqQgJ/KP9g7RgfsPUu2ZzqN49uMCsoU5Z6UicENECXDmW0cvedTRZPXr
 gSPw6RzmUIdV8C0AMd+xFaoRReRL4KPqcl+Ec2KZw/RUEUpTaouxgTsk3KiA3RGMkJVKvYxZLND
 YmiURV7WPfaYtlYbUTC8jHfje7SCSUZj8s0OUSEA7iErdIS8/pwhcWkZEXBfHuO0OGkE/9v0leX
 kltdVoaR2tWqcayJZh234yW++cJ41aQIFdqBb6B0IQxnuUj9Cls2Ewnr60ErSTqWPAx4f6nEJYq
 14928RUqu+l739Mv5hK98kLgq0RUVT+NWDzDLDP99eysC1QGgH12ABkV9LRzxcNtItjTLoF8dXN
 c4AcDAtO/kwLZOHOHyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Cc: stable@vger.kernel.org
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Changes in v2:
- Cc stable, as suggested by Shawn
- Collect Tested-by
- No code change
- Link to v1: https://lore.kernel.org/r/179774152738.10793.9216951725057115256@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
