Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259104;
	b=x/4pvh4HoHVPQQEMzKvQJmUqiKbawHZQ+aZ2iOP33bbn5ysQqUTDAYpGMc0gtLkg9PU3
	 gLFVbhi+58yrW2KccG6AUQA8xfFi69YALYg54qigOD3KbdIVCYkKKpPNUXChid1SND5Kp
	 jVfZ/g3CvMhfoFwnT17KHHluT2RkDIJGBxy6/BHyyQ2oFTEuuoywGpWP60Cbw3ASEuMDy
	 waF5nNOLOvnFNiynXxhzm6cQNXB7IjxOpdSnbAZ+86GfrQJNoEwlBwPcoXSEtqKU/QOyp
	 y4/JWYbi9BQMIrIwb90hK5rEAyo+U6kq1Ao/kWUQOGpet5Vm6mfaCMYqEGyARtQ8UWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
	b=Z0e60SHS9t+aehfr+3rK/YPzacIy4OWx4AQ5sbZqisfva/2l+9CX+fC48ci+xDv8QQEe
	 XHcMUbi97H8p+9e0VfqKdYEDR40g65ymSdaVr+hek3HKRILT7priK8JBa6fEWBX7Xqbuh
	 i7J0NDADUh0FCLmfFjld5qIEPwj8wGwU9VVmyxnGMvKD88djHR33S4XZtuFdZK5ZEWd+E
	 6bJi7QEMDuqkiO9DuW7cB+9PjjivnpZiSh8m0nmHzmDURR8OQL3HwkOf8sEX/CyLAJwHR
	 pisKEI9NTuANAzPUtPDf8zuLzAQkcDGhNbMZarA3mmzjDmmNhatAHIfmImpslh0Sxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEgYlsi7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDuE8x4B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F68606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEgYlsi7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDuE8x4B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9nc1530899
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=; b=MEgYlsi7hhd29pem
	F+5VklKOClqxJwA/3gj2wnSCXOZRWjnWZaD9p5E/5an/EAEHvr5E3UQkuTpnrE+B
	3YuHDikjwep2zpl4I8VfodZFP5onw6hD/c6hv7egmiL0MiuUZuI9Hs+xfGT3siN5
	L8wbxg8J6aaNHl6hRMh5sn/BApWUL8ON6TPOfzTYb2X28YYkg56VaXNlQ7p8+vi6
	2Uorq/2/472Sgj4X3ChIwS05iDpfC3Q3M+BseECth6UMp+jGUNILzVGWb8PLXcM/
	Ru5FKM3wNatsFeFJSSL4EGHQr7IsEzWkbvB/xOrgqbm7rhsoFlJqt2DiVYThMAyO
	gakYuw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8r24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso415377a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259102; x=1797863902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
        b=NDuE8x4B/HStuK7b21+uIQNKzLpocWWxjh0TR4rkVOwWaQu1FLB4PTbNynt0dcZqyi
         XLdE0x9EWtu7tHOrxpNgClWtgmxJqvTLDh+ASXYP0dYMTHgN+Zt0RcLdnIZ75HQJ2+qV
         G/fL0Y2MsduJhPSU11SPAX2/+JeYnIolkmqRsY6AUG/QQxt8WLW2Je8uYa/XkETfI/W9
         cUn9mU2gHHBBGQQG6bj0tYGb0NNib5P8CMMuL+PY/sH2VSYNph9gjt8yd9YKKKNfGGwn
         Am2XFVIXffNGxCy1oe2vTZCCLxhAzJ8Aw/WljJQtDrL04ZAHNiH7EdaA/TJ/3r7Sr+E/
         7CnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259102; x=1797863902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
        b=W+9+I1b+TlGTOkNd5ahuiLSbSRYewThnJe1xM7IFDvan08bvr0u75EuwE9y6Qs6B7H
         lic24qv4YHF2UYg9ZJ0vtyCeHDVSmcxxwYiO8dgcWRarhWhBh21RtUmFEHgUrqhhFp+O
         AaPQKB/p3ashc/Eu7Cz9KTBfqkEnQJZ1WtNjbLvxrEMRsCb5oZAzZBHTCMt149iPdVaW
         BQJXE7FcxwJI3wk1/H7g8lQYZl5MQVNEpzG2Lk43aRtDSa5qtLF7FfXCR1wwel8/mxHn
         EqsIDJtGmOMoCdZ4Zx8Ro1ECrVcSPj/X+q0zEKFJeKIelVIuV3IIdFLOuBu1ZJfc08cJ
         /QkA==
X-Forwarded-Encrypted: i=1; AL+hErH7Vvb+ovC4dgdsf+phFILr2txWiVXmVpOvbFdNrjTfPS1ggcfvEjEBNKi53xCCje3ZpPOktIpF99SxOT9x@vger.kernel.org
X-Gm-Message-State: AB4q+uFvNhubBLZtsVLz/JqP/T0/FRGc7sDCFygiewnk4w/HqwQeyZfu
	McPkNTj6n7G1PTOJB5wf3QDC7uVWdSciJPOJBLp8uouzQT6b2E7PIL2LlzjvbNaRtwSYRKbZzCv
	/xWeNK3bygCsUnyNjYZ9N8BBRvAKQRABh25trbeWXHkTAfHsrES6CuTf/+gnlknsOVCuM
X-Gm-Gg: AZFdTZdsmjHxH5+wAuANV2pMPavbCzugculG93MBzqx/V/dGDQmPeAiSqHJDrbkQTLl
	uCwgN2cZ/BjIvaoVe4Bk6F88MkYtZspQ0rK5w3clG7bbC0Mb7Yk+amYasbdN8ubXfhZCZ2Whg/G
	9UXrAprT/wMqxvDcdew+eWbP8rOVv4yQyXARBi++L8WmIBvq8gkTrBry7/pbkcA1nZf1UR5exWx
	SFjcBVXhfH8iiw2wh9pCsVdXDJOLR/jicMdNURaoRjGCKFSoZzh+x8oKefRAp1j1N2cqo/rm7A5
	i9sooWBQ7tEc2vq5wdiCoAHJEIteFSE/4cTYbEvQpWeS+Ko5C0hkqew38qKT6GF2EU0pJw8wYQE
	rh8NqtPxxvWzocusLQgBBuEJYI+ZOSugVB9C5teiq3W65faCkhHRDfreaV0oZfVRePI6tPqi2
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b8e0680c5cmr5346139a91.31.1797259102065;
        Mon, 14 Dec 2026 06:38:22 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b8e0680c5cmr5346098a91.31.1797259101514;
        Mon, 14 Dec 2026 06:38:21 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:23 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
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
Message-Id: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=4381;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=9XS5YKAaUVWDYMxQa7IAZkOLNV1QLhb1hfFNt9XsSTo=;
 b=VwfzDzr3i4Cx1oC+gow43tDh1xufnl1bqPIB0It+4pz+E6cwHcujumAmAKb/fQJ1bKtx/cN6o
 eN6aDfkJDcFB/B9DUxLbvKD5j7pgeFdRQ7kVUKjyhEEj5HFPv0RGnx9
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX8gEAtJZ/ygFa
 28pOXbUZIy8lVi+wKdPc50yQKl2smxcA/qj1DUmVi6o5XjzQH40KXzDqBBbkLFwsQiDgbA8vNkm
 trclTLuEYSiylPrSzrj/4pD4pLBaa3/4vgRtSwIta47ckBkXAPikJEpvH5KFDcPjpnVCs1fxB50
 mO3ZdSyVhQXvqX2oMAIbM2O84ioKLvCDUcl1gAcuecWs5oiXg8sJAQ5XI0btnpmUHR9i/6uvgKB
 WHlPhRlQ0Pyg1sMsIj6y0vOIcOns4kelGjUC4IdSoNedeU+CZhb64eugMEiaHHrZsS4jPIuAKSM
 RjrH/lw2FYfwFI5SnFZnK+9Z3sFYG01LiF4LZiez4s4f6KBPjYHaXkDrNP5jezfUp5fypySnUW4
 lbAbQzEXfilh3zosA4Y3UE6BpBZjRRQpFfrrAoJNcCbRqFGNlC2kbQiihn6cwQjrdS7Oy8rBiCZ
 H5x4zrl5vcN6APOq72A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX+H089PCon9+o
 X955z7EikIkS6GXH0MoJEKZ/YanCtJNwp/sknFtUE9QptKc57xW+DYOPJHZGeKQcDpoKu7P5kfx
 zY0Fh0MafEilpNfygAuPDUh6YtLKLKo=
X-Proofpoint-ORIG-GUID: t-SP195BLi5lVR5iEM5yQgzckXz3fRFt
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fff5f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=bGiV2Qji107hfS1AHBYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: t-SP195BLi5lVR5iEM5yQgzckXz3fRFt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
variants.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 62 +++++++++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index 9826ee77f12d..279919e78897 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -154,7 +154,7 @@ opp-310000000 {
 			opp-hz = /bits/ 64 <310000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
 			opp-peak-kBps = <2136719>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -162,7 +162,7 @@ opp-410000000 {
 			opp-hz = /bits/ 64 <410000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
 			opp-peak-kBps = <5285156>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -170,7 +170,7 @@ opp-572000000 {
 			opp-hz = /bits/ 64 <572000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
 			opp-peak-kBps = <6074219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xe02d5ffd>;
 		};
 
@@ -178,7 +178,7 @@ opp-760000000 {
 			opp-hz = /bits/ 64 <760000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xc0285ffd>;
 		};
 
@@ -186,31 +186,67 @@ opp-820000000 {
 			opp-hz = /bits/ 64 <820000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xa82e5ffd>;
 		};
 
-		opp-915000000 {
+		opp-915000000-0 {
 			opp-hz = /bits/ 64 <915000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0xff>;
 			qcom,opp-acd-level = <0x882c5ffd>;
 		};
 
-		opp-1070000000 {
+		/* Only applicable for SKUs which has 915MHz as Fmax */
+		opp-915000000-1 {
+			opp-hz = /bits/ 64 <915000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x100>;
+			qcom,opp-acd-level = <0x882c5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 960MHz as Fmax */
+		opp-960000000 {
+			opp-hz = /bits/ 64 <960000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x80>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1070000000-0 {
 			opp-hz = /bits/ 64 <1070000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x3f>;
 			qcom,opp-acd-level = <0xa82a5ffd>;
 		};
 
-		opp-1185000000 {
+		/* Only applicable for SKUs which has 1070MHz as Fmax */
+		opp-1070000000-1 {
+			opp-hz = /bits/ 64 <1070000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x40>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1185000000-0 {
 			opp-hz = /bits/ 64 <1185000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
 			opp-peak-kBps = <14398438>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1f>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 1185MHz as Fmax */
+		opp-1185000000-1 {
+			opp-hz = /bits/ 64 <1185000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x20>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -218,7 +254,7 @@ opp-1350000000-0 {
 			opp-hz = /bits/ 64 <1350000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
 			opp-peak-kBps = <16500000>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -235,7 +271,7 @@ opp-1550000000 {
 			opp-hz = /bits/ 64 <1550000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3>;
 			opp-peak-kBps = <18597657>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x88295ffd>;
 		};
 

-- 
2.55.0

