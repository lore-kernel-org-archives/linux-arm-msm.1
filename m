Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259097;
	b=3CzOtLNyGvTB0FzqDS8Rbk9TsSRr8MZjRNeof8OocDFA4r3XRcziUYLB/rel5hdeUg0h
	 OTV2Ittyq4vl9mw27ZTOaptxOb9OiPBT/0vH6eDloSed6nwf5J1ZaYgkEitDNk/3MWn2i
	 0WkjHrJre5HH6+Lettz2zcFcQ57K9QJIAXV+rfTC9eThpZfS2Bw61s+X3JYH9+6lBQO+t
	 P1RbVLiiRCqp2DRlA3DY8joi6uqrcZiSp9HMaETzzZ8lkGqZCzxb1VaiLiMHMwUTz7fv7
	 MjiaGXosnpiS3+GZjydliBnTw5D3++CAn+p0bF668o6/IkAEP9BwVfAR62vd331tz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
	b=YM5NrjF4zxOIuh5GjhOb44CZetuoKdG8tkGfba6cFTbjIuK3kBcsSuXNsVyKOSrCCqLM
	 0MAorc+07cI9PiB0cGcoNm/WjK2TNvg0ZzNxVZavzIxtsy6PMApjc4XK3PoE0DB2s5hTd
	 XUYfKOiR8atPAdyouNzq5Xq9VV2bYt4U8B00PHw7OBygVC79n1PzE3MBvnDzKEU6YUMWU
	 h1Mv+la1E3En95l+4ArQGQaNk+vajaLYeNM/BFqJOebjXoAobfhZ5+7KrQ9BJFoPSgKcr
	 MgNfq/6Y/B7pQznxR5gYpn1X0ELa68ovjUzMF6ImoDowHMRj18I6UIPvqN0csXG4vEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3l2Hwse;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6bMAORx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D30A606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D30A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3l2Hwse;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6bMAORx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqVx2324216
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=; b=Y3l2HwseEsT9gNcO
	uMK9LeGGIP8NVM+NtJXkhbTfcaWkdjhoIeZZ+v8VDgS1Cyqe4WiEuDNWVYBvvG4G
	EGHVtKSEnl0ZJlkfWD5kbnGQN42zuPtlL+wJMedo4lbYmJuL4kUaZVr/H5gVdLE7
	3wMfu4CcuRQF5Ug2/bEd5VRblJ1kpCc6gAsioe9amUbn/fQ4RyUKLrh48gMeyYHG
	tABsr69LwmZ+YUxT493lFUf9nlaWldL+YD4PZVxU632YhwZzSmXMv80XAVl5FmWX
	RZUCr0t4XcPYN5Ax1hYGdossjq6+1czVlxOye/eZrbnzermUYqRhUonuoHsxXEk3
	GWoMWA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1dr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4583450a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259096; x=1797863896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
        b=c6bMAORxrxwp2BTUcvacWcvYVeJD2cG9b8ulmU2xqZDBy+aTd0cFh3KvWc5qOwkm/E
         lq4ItsjCC+8L2zAPnUgTwIMHJvI9p7BP7aqWbQUEpca1hc4sa77qBqpOtn2RO4DKCpBd
         17xlJvtEW2VD68Ma4XQpkDwpdc8qlbeDYguy6bRFzNRBv4H7OhTpH7o9/qQYZRQO73qC
         mbeuja0I24rgqvy3TDcb0tv1i+VA3a6H0DoFoPNwfYUe/2gyX1ynAAMaR5uWV4MO/z4U
         SEDu2xnv00WeTRnoNCV2jI6fhc6AHvpn77GweBoitDzNp/nUE9vXj9baUjm6ACAlKw10
         vvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259096; x=1797863896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
        b=YtZu8qgPSn2Ol5kiccliyiye528HDIb0j2d+A7QOOC2YeyfNWs5y7zwrfkV0y6EsQr
         +7UYqhSg0Xu0KhiXObTq341xhye4dMl169/VPbjma1eIS0K/ZIxsh2zFEtdCFjPB5/Vt
         Xnrjt8DmJnikOYPS415k0hOy1JBj0WjSX++UZlKtWAfWY1tWRbHMebIVBb1zltJ52ZBn
         uQCPZsSHrT9utEC7uvQdvPM9ju6sIitvjdAGSnf0vPL2Ibkc2vR1zknQjjhdn+olRvWR
         DZX1nXkpoQoVMgxLZ8daoZdz0r1NqThXKUwFNB3Q63mNiNZpsCZWKvpRCERH+6Rhq7Jp
         KxNQ==
X-Forwarded-Encrypted: i=1; AL+hErH5h0zIK53tS7Hw8PJYdw8LDra/aNT8LkExsVdEBTvSXnFcgvB5k3xrGjx640fUse8QrBtQ1VHz9mMVjPJo@vger.kernel.org
X-Gm-Message-State: AB4q+uEw7QUSF63hnCm+/5IYaU3PXjnB8ORdWk3AUdVFw+ILr0J1YcaE
	5QAVzQCbxOIatULNYDI7n0oky+Hb7xU4KYtZ5EsStjMhJW3Og/kXDryLU5BXWJ/qLp616qRI2Z6
	ySwEfBGqyCCD+8jfWrWr9uggTrbRdOoX8yfV/QtXtBCk+EwWd0w6POHR29fIyG5OAJbf7
X-Gm-Gg: AZFdTZdIcBvAyCtN7U2NNywLUuLZEGmwFOZIqAGp9zGCJbFqcrhH4jqS7GrYBQdnben
	xpGAip8AYnc0JgVZ3P2753p1I6Odabho8LLNBR+LjvO5k7F4HIYiPwGDnCa9YlaI7WZ/XIHH2sW
	ILFi/qyCK3taVEyx0l9vwtJdEpDTavY7p1ZbANInpKMrk5wG3aVfxq5p2JpdN65C6NjDH8XRFz5
	bMq+2Uj5aqScPMIPeNUJ3L97tFjLnt/VrY/wPDgs3/Me47Qvf61mi/OFGaSsbS208ophHWxccrT
	PJp2usfOXGcjO3WxWtzxUGqBxn4/TDHbbOK/kZt0S46NIVdN5aVUExZnfcQzSu5ilA6gGs13MqJ
	6FWvJPmKoqw63ZeI+1bnq1iIPtYy52xXsK9a6BjuvlsbYNIFSOnhebXZ1YWRTdIqlV2/mb27v
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8e9d2f593mr5162024a91.1.1797259095521;
        Mon, 14 Dec 2026 06:38:15 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8e9d2f593mr5161980a91.1.1797259095041;
        Mon, 14 Dec 2026 06:38:15 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:14 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:22 +0530
Subject: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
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
Message-Id: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=3997;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=vK9vg1J+SECz7yXEE51DeJnQl9rDPWqMjKEAXyV9iRM=;
 b=tJZW5/jZeetqsZhaYDjo9af07yp9zBw7c1xMG1w0FQC5Im6RgdQgcpCKlOt19RWX4vuModjGx
 5WzP3gXuRcjAjP+xPnPu/hIghlUjbMASm33j/xCakwNFe4SnZXcGM+W
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: gCHrlB7ys8ywd8rCuDSRKNVKJ0pmEpOY
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fff58 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YhrUOGPP-lRDC99P2LUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: gCHrlB7ys8ywd8rCuDSRKNVKJ0pmEpOY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXxKm699KLXmyD
 MnHYSNX2Y+YOODVunjyGDPGL7OG89tZYlJreKQYaP0rI009ecjO8EhysfROW2MLj+S6Be3qrLBI
 f6QCKG0RnedzRTkn1v371eeVzPVTYBmuUu/NBYfZAgHzXGFLUSsdCanCUDyVMNoaej1Kqr8CJ7w
 RoLk4IJ2K9aSEFIYDU/lhaFKitFdflwUTjYRPGLmGzwRKwqVEs9Lchxz01+qwFqtczP1/fWR47E
 T+k3zxph0K5pV9T5QoARYJfdUhxisQyvKuNnSXpM9kIFrZBzR8+kAmIvvze0Y7/jwbG10LDVdUt
 yv7AuQIeFjJwASPfS9T6hYzhwDmkFtKw+tjm3sAoMVhew7qjKxhBJDxUMkXyL7JVcOgjlH+Fp9f
 jJnhLDFxCZX0w/LN5XbsMeh4UlF3WkNDxu4q2gTKwEo9lfRET7iXWhjo7GlZj27eUxGb4AHfbNL
 3+PPAWzzqI0XbzJ5phg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4httwoZZbwK1
 +9/lJFqGQZUvpI3S3AgfNiaSb7xAEsHDe8+xiKRZyTee7oC9VbWnUB+RX2yjL3MFYXXekJcziT0
 q8EieA9Moj+crIzM9rqtK7XIUmvPYig=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
settings differ. Replace the inherited table with a Mahua GPU OPP
table to fix both.

Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 111 ++++++++++++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9826ee77f12d 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -25,6 +25,7 @@
 /delete-node/ &cpu_pd16;
 /delete-node/ &cpu_pd17;
 /delete-node/ &cti_wpss;
+/delete-node/ &gpu_opp_table;
 /delete-node/ &pcie3_phy;
 /delete-node/ &pcie3a;
 /delete-node/ &thermal_aoss_6;
@@ -144,6 +145,116 @@ &gmu {
 
 &gpu {
 	compatible = "qcom,adreno-44060000", "qcom,adreno";
+
+	gpu_opp_table: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-310000000 {
+			opp-hz = /bits/ 64 <310000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+			opp-peak-kBps = <2136719>;
+			opp-supported-hw = <0xf>;
+			/* ACD is disabled */
+		};
+
+		opp-410000000 {
+			opp-hz = /bits/ 64 <410000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
+			opp-peak-kBps = <5285156>;
+			opp-supported-hw = <0xf>;
+			/* ACD is disabled */
+		};
+
+		opp-572000000 {
+			opp-hz = /bits/ 64 <572000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <6074219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xe02d5ffd>;
+		};
+
+		opp-760000000 {
+			opp-hz = /bits/ 64 <760000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <8171875>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xc0285ffd>;
+		};
+
+		opp-820000000 {
+			opp-hz = /bits/ 64 <820000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
+			opp-peak-kBps = <8171875>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xa82e5ffd>;
+		};
+
+		opp-915000000 {
+			opp-hz = /bits/ 64 <915000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <12449219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0x882c5ffd>;
+		};
+
+		opp-1070000000 {
+			opp-hz = /bits/ 64 <1070000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <12449219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1185000000 {
+			opp-hz = /bits/ 64 <1185000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <14398438>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		opp-1350000000-0 {
+			opp-hz = /bits/ 64 <1350000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <16500000>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 1350MHz as Fmax */
+		opp-1350000000-1 {
+			opp-hz = /bits/ 64 <1350000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x8>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		opp-1550000000 {
+			opp-hz = /bits/ 64 <1550000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0x88295ffd>;
+		};
+
+		opp-1700000000 {
+			opp-hz = /bits/ 64 <1700000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L4>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0xa8285ffd>;
+		};
+
+		opp-1850000000 {
+			opp-hz = /bits/ 64 <1850000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L5>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x3>;
+			qcom,opp-acd-level = <0x88285ffd>;
+		};
+	};
 };
 
 &hsc_noc {

-- 
2.55.0

