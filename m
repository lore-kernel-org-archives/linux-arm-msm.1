Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407338;
	b=rNvE7WhKXQUcTa+NlwsDYYsin4prX/LYwzicbEjXtVgb4QOKovlb0OW51LrUUvOZABuf
	 9vHle2NiC5cYsGF6/DXGDekBAc/N0pYjn6D3ebOafH6kMbOkO7v8CKMycHPBaFLGLA086
	 oZf48EIJu7+M971cRDJmDxOLygkdzejl+Xw0oAvcrlUA6N/c9ffwkXYXSsl5tnuMTu8J/
	 grPHcg/DyREaOBpukUi0P+i6IlZsjZpyz/PULZvqC9EG2QJpxzDAduAaDBR0wbPK3P0yU
	 kUi2Fnj6u1O3Y0LNPyyXTUrAhQJC6b4gIzCMyKimHWP/KkMN8KOgc12r+3wCegR4zIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
	b=iuw8KAsdsQ63Zpi//xb52iyiRmBJ0iRBC+dVlYW1O6ybVbGlwX6ZzkoR37NuLz7mzaWc
	 wnRJT34Snmjecgk/IW2WxaCGYqEqRXScB39yL59U2rO7LKOWr/vATmY3Q6LIRjrzyhNd5
	 H5mlj49L8O4Hh2Jb7uTovUbpkR+2M9F9h3tD4lxmV52I4hRBzI39GIlbTIB/5kzqcofB/
	 aqBp4p/gv1efS3lXRzzmf3ibdeHB2ksOeUq08qXoR8ekY4BWPfVYkJsuudnY5BaQOWEkV
	 vmmPgBdxhPsFrpYH1iXiWw4CPpCY2zvbcZZwFyX2ulL8tK7R7fdyyb2HCP9RhmVq3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F65606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F65606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7bxuc2549625
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50g
	sagVXeVM=; b=c6visyFU2gQPxqjITK3gPreP+4ciaFstGgpdXzEWu2Xe4N6GScz
	tM4AXd1ldt8tYgyCdC95vxetCuzAHQIklbSiEuhCtBbeaWgaV+2LROs8zhBaqT+S
	XdJP0q/HDc5mMgf8bBea8RtZ2wuux2miO5n2KHkeshcUPE/Si0VLPuYU1y1BtVmh
	Gjor53ZMHwqNi5QwK+0iC5ht7U0ntUtdtwMb+2vd2dfzG+5KlwKol2aYCktK2cqs
	VCzHhs/tyZ0y1FlBrUSJVdvf+vlthflM4xp7DiQ17+rN1DT7AHIE08g/S1WVIVII
	yOAffQkWh8+dxxu+gPX/27My0cv5EDS/gFQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1e86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053ce0234so2681735ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407337; x=1798012137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=E34CJHiFnwWOtcZOCBLk8Zlt8ZvltN1bR1YnPUQmhv4/wrhPpqGVQRrb9zf/lgsKv7
         VO8P5q5TcP3ELEDtoTrnI6ws+OR5A5GuuRD58Y8bUXYUerMbnPoVCwCGMbdLwuspqJUK
         ZUpr33YpOnvKFqZ5ecYVELUOeXQ6UKd+ce59TGqjaKZmboGjzlAAflhiBMABU11YadoS
         GLmXrZ1MVl87/ADneKCJojWEaP88DESdRzd34/AF5zvsHSl3p0/j3l31b4n6oKf5vdTd
         vevbbLbxouMeBSGY0h3jiBwj3bkxfNnzX+1vZWGCBLbQE3VFQF/IJl+JiMlZOe2EHfWf
         0VBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407337; x=1798012137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=pD8rnA5Rs0evyFWhq+Vyk4vLb8z319f5ZcUhCM2LMGi/3EJBfhanrajpRfU8q1J4Jz
         EmK5cfE9lMhpDpZStQ4th8Jq6lA/ItkXdoMU3s6D4JTYNsbY7MOtiqsG3SeCdrMBwlUN
         Xx8YZwJlA9Uar3zXH1NhKFi3r2GwIYxZZxK15fMDCRan+SLJqfDQXkuoZICDjF0ils9v
         BPWmtQD9JB4/+x6iYiWe4wa2XDMZk2kVwiBTRmUbXjRqxuBxJLtN30l3EKxWj6T4dAAU
         ezEzPCazMPU643j+qT0+0x00NsZtEyf9p56H5tSCijvMtCLPoIdi32McMYosoNmhSB6C
         inGw==
X-Gm-Message-State: AB4q+uFF08j+4uEkPbsUUXHL0QCOdALR7vheIhHkLvzyJX6VEy9mJImN
	vDDlxfENySfAgVCIELxzhR40K74IQ6LS4TJCWf0IsfLNbkGtm1QEmJj14D9WC+kFL2CY67h0yES
	+9lEsRVPtamyWFd7/wM5ipli3L14FtijMEQXS2TGtVFrnVUvmNIPYd38nlkE880zgkx80
X-Gm-Gg: AZFdTZeQTopVSmCUvkCR2tSwQroZgNA6CxygfrJ2PJH9se6xnichducYJ3VidIj8JnT
	ETzOohPnZPSBwH5Mee87SvTGD7XJCeGK1ctEZlWjCxXv/mpMs7Dn4R8F9/xmoGmyOlVCWBVLLEG
	dvL636xv6q0oeLxUZFRxq0Y+fP9KypnEJ/3rDVJ3fTaLTo8qjmcQmdTvOqITJLazV2AMGig+H8i
	qTJZM15ScNzm9hZkZgMBYRLe5r7qkFIyUexZbvYHTAaymY0eskUWv4r9YMxKyssbIlbIVjrI8kV
	cJrD02yzVGeXtLWN559j6j5dpNruD4pDXxDTIxzmKIR1cjYt58spfi/BGzgOBVgt0AmfYR5aH/i
	J+q9JLAgJKIpm6USberpQwpUKvzbQzINuaUJHxbES2ccLrQTxgAqF5VvLHLeNUh3I5W7WKfdE9i
	yLp8SKco+tn9cZDK8yukljGR+SdYhwIwhkIYifJ1CCVX5SuinjVeFEIyR4V8vhtCqXAdhyalXYx
	0LHNQ==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084405ad.1.1797407337022;
        Tue, 15 Dec 2026 23:48:57 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084085ad.1.1797407336340;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm38129415ad.49.2026.12.15.23.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P SoC
Date: Wed, 16 Dec 2026 13:18:48 +0530
Message-Id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kPUTooHzi8XtVHgIAlM19PxMFePD9LMl
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b224269 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QnjJ4k82wJKekNlt-_UA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: kPUTooHzi8XtVHgIAlM19PxMFePD9LMl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXxh+/yqUClOeF
 Jmy+fhvtVJYnpW2yrDNDS170n1Shn+bmLlnPKjwIe2rYO45nkfQpvurZu6PFGg83lyzcOUpkKx0
 CQ2gGXcjktH/Aiu0MO1rM/cHLZ0y3RE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXzq2p5vwdpK2/
 vOAHhH5hDNxxWfU2idibFamtpyXvqu/7G0z7/udkvOzKvxyyQND4awrAUwT2ZOAkxFpijBrZ+bk
 /TcpBlX8Fd8gAqCXGqb0IZNwq/2fii/Frg93WlPrJcrpSBQp5GNuOB9ts1WzYZptiRzAaicv6aL
 i8yKBS2pfMxW9HYI0TDPiJEpK27aXYtXXzDZSTTXZlxn2OsS1GA3FsXzPl+GpKa/0432pGDTYJh
 5ccY65ouvru0ZbY72BU5U/qOH2Y5hojtPzRCTm/ehemyM7cbLhcv7yV4pIRrogiOj7lyXDYSCGR
 WCeixWzVdwsJfhTP7pSECVLXDRWnvC+VKrZ5RU/100QuOB6yic9SG9BivWiJzHzv2/zMM0dTaMf
 4ADFfJR3YYrpLsJoMa7Ji0YAcbLRL2ppJ6SjlnIry5uOXcaq7VasWPhPxMbyqZPIlnfQB4JwSpG
 NIjqHkydXdD4rO4RFiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 .../devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index cbad726163e3..e00f89c333d6 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -20,11 +20,13 @@ properties:
           - qcom,sa8255p-geni-debug-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-uart
               - qcom,sa8787p-geni-uart
               - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-debug-uart
               - qcom,sa8787p-geni-debug-uart
               - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

