Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359995;
	b=i3xSU/z7OMOVbug7+ywsHjysDvOeWuE/+W9TDbkBkTKaE4BmTqyLSL4ln3FDr+oX6oVm
	 lr8v66B7N/4qUKrShuB+JyBtmuFVstmNdMKBt3n4vrK7x/eozsPv3Xh7o7RpYMqo3MYet
	 zVzZ+bldT2i5SFfxAg+BRnbQGzqI9s7fsXxrDoXw2WfGI22bjdB3T4hE/1c70Sw+bCOI+
	 Pax3GP5h9Q7Eutu/3QC5EWjoyrx3l+AGg+vB4JPUUq3CdyHBTaAoyXbp26TvTcy25CA2u
	 ziXn7uEjxWvmxP3Cq3vy9hASjzDAPDHjyPhnDFOWdt6oIUCPMVAytX8/H9wBEgv+FwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
	b=RLWL02BtY4OvIDZ2tzKe4xdqfNhp8wkVmYGKBIaAOMAyQ4FrEap1sp8GY3h2SaVlj6jO
	 1AtO92a8qsN1909fKGQ+OwI732olhxoeMmH7dPsmTbH7ps3GKphsMOtIVMZR4YKXH4hm8
	 wpeqtYfA0P9AkIwhjOeePDkC2HqO1PZQfazMviyF0+MghUwhMPlYQqKoEKimVa7rH4Za7
	 sUL5ivzeqrmcyvL5p3pfObHnF45n7IbCKeH46fi4Tm/Kt96DSfSZ8cpbRnLWR7rA6ysn+
	 FzdKyJ+dYpI6p9yxfdZJfR9/yb5SsyEM+vhyosQ0hm5PP5kbaQi69NabSIpK4hgYyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fBzIQSZD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnESgpxO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB93606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 04:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fBzIQSZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnESgpxO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kGPk1100925
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 04:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KqUKNUAHzvxEI16l2XT36A
	177lYpXpi2HI7R0X9rYx4=; b=fBzIQSZDTqGmRfZPMTfxGDU4LZCV7VLIkzRwgd
	D06utinbw9t4MYpJKu0kKUkepwiCOkMgS8gENrIFfe2x4U6zeqEMryJZr55kRaPl
	inzKxqEjf8QNpHpakbL9NpzbAJMFU5JPNvP4OIFu/mKVk0hFSHYNBBBT2u8aYQyA
	udqMhjyjA0eL1Hf9hzOp8jTKplMexwlO+tb43VKq8jT1q2KA/81tJJry4gt1S8Mt
	yaIADu9hEkUmjn7OUYP9gnmB9qQ2GXd0DIOVW3ekpJBqdC7yst7khT6gGBkaeq4+
	GIn9plLuGy8HYbyUGJ9/vRwq92XSgWZjNdBH2DBMykRbKQUw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20hhhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:53:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso5335105ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 20:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796359992; x=1796964792; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
        b=RnESgpxOdPhrapTGWKFtCQ4xy4UNewfvjB0tMHfNPWPDn3ym2CvoVugyr2r5qHSRM4
         BaUVQ7UwhUYjT+Lv4JCZ6iIlOYCZAo6WkaX+uRCKUFCIton/cBrgCpwxLncZO8UvufBc
         p5J6rJZgpYOE36W/AVIZAkyVf39VzAGy0Gk3NGnc6vyl56D+BANQMatiP9vTETBrGD/1
         Fjb6dfmYx5opvAydfEqg10nTsuIxbKeSBJiQX+GRvlYtiFAv/GEUrOpkfBTC93QnqOTe
         tp6sUivpvzhj/QlasHd1XSnnAkncPa6qjq/t2PLoSoY3qG6s9HG2IulxSa7L1aM+mkEY
         A0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359992; x=1796964792;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
        b=luph5hEjp1jiO4x7g8IL+5mVLW/E9ZMkjMwMwSqJMw+935UCvlcQFAg/GcEkB+8zvA
         t6/6zaK1lKs1V4d4KyEyUkv4Sl40fP1eCbGiEhCkr+6UOnNzjafOyiQHHMlQEkzl52XJ
         0GDF1aO20ldsMfoBKjyLectVKPVmEozGaWpDPLgcBM1FIvcPANOh+LVz2sAqwILXn5Ka
         08yaRPBahJnTBYbiAituAHfLx0+FlcgnZAXv/D3bDA2iTNERMDRFg+GvkxCN+pRwbfUy
         Ph3r1ipOCxkKPiqM3uh3r7nt35QxvpjBOBpdOM3UD05VFLjtLuyxls2PnVfDS/ImnSfp
         hnwA==
X-Gm-Message-State: APuU4Z+J3sogUze4kDzen17Nhjq7e/J81yPJHKHoPccIbUg2sp4v0hz+
	v09jMdnyo/nHKm+333PhS4bIKUbnXce+/NKbUpaTUPPZDVhF6VmlsdljbXlLzyWmOx+esUXXvrQ
	h+DiuVIdIrDvCKrO9f6Slc58YNmGn8K2+olISq8Eto1pqMZVKtlMoTWHjQvm8yh6bBB6r
X-Gm-Gg: AZFdTZcuXuRivBdI9XQE01u95HbDtXxuEBqabMrvl/iFv8DU1ik1obgvIFO5oSstimA
	3VQJDuhFGQ1Q/giNb+jdk1zJYxhVi9IJu0i1kTYTAc8F/y5M2ZZLizXznwG/1BF4sOUeS9Vsy2S
	PtJmwkX/hd1MYb7CYTq64rdTTPV38jy2nVhh0stB+/je0Cl4r/nYjQfGsUr/34m1A5WSp2jDOXV
	tFJ9Jspu6u/1lyJzXlTv1hdGXufwFdsXw0GSXES283n3AaXOI7US8gvEFQQXTEdtcCFNxczibEE
	6+G2gbS0F647QRG2aTssJOufhPt/0y1jn99xJ6IbV+xt/q4hoYNvKd7Zt1OEU6q3v2t04JDAhPm
	3b2+Idme4jpSelTLYBxOspNNPAJXI2VyodDa2HAZNkf0JAnLgqCQg7wlNx/rJz4L9nei8+rwf09
	Gxe6RE7uxL
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr8380015ad.6.1796359992273;
        Thu, 03 Dec 2026 20:53:12 -0800 (PST)
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr8379795ad.6.1796359991761;
        Thu, 03 Dec 2026 20:53:11 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm4388895ad.23.2026.12.03.20.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:53:11 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 10:23:03 +0530
Subject: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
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
Message-Id: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAC5HEmsC/4XNyw6CMBAF0F8hXTumD2rBlf9hXPQxaBMLQrHBE
 P7d6kI3EjeT3MmdMzOJOHiMZF/MZMDko+/aHMpNQexFt2cE73ImnPIdVayE3nYBjA7ggoYUvAO
 cRqi0ME5YaSlFkm9vAzZ+ervHU84XH8dueLzfJPba/hMTAwoWm0pZqYxy9tDFuO3v+prrYZsHe
 cGJf7Ga0zWMA4PSGdM0FKWy1QomPhijnK1hImO8roWUWDknzA9sWZYnZkQ+ElsBAAA=
X-Change-ID: 20260714-qcom-bam-dma-vmid-ext-8a3bd3c5c00e
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796359987; l=2670;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=PrsP40dz78s2UZfZjho/tUmUmwm4aPmoIjo8IY41Rn4=;
 b=CmBi2GcMY4orTWrW8UMEvl2wNVIlHl7XyoRhpOt+m4LR3dbqrdA0hXDEdHwxr1KzsLcMlQ1FN
 nA8KEAaoCQvB3qYWTWy8VomgapLdPljSFVmJMy9L00OHQHSATo9bAtC
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b124739 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_tQzNdYRXts5BJOlV6YA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: jvPgVoCiiO7gqqIuNf7eFY0mEQ2M77eg
X-Proofpoint-GUID: jvPgVoCiiO7gqqIuNf7eFY0mEQ2M77eg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxOSBTYWx0ZWRfX41KBQKQndwXo
 oMf0jEPU4Q6z9Qqhkx26ZE+3mLGeg3M+3GLCBu0CsoBSCA2NMQb0+s606OxVr+Ro6JmAMHIib6n
 zrMAEB2GHTd6MF2rUhzo09l9fmZmkcY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxOSBTYWx0ZWRfX8IY/KP4tx+yB
 Y6yV1ZKV1FIyvKAoJOguf8c/vGOUTvHf36008Tw/cC7ma16EBIT6z96aOeZChZyy7x1geCz2Qpe
 fi+0Wy4hoPzU1KgZOPhmQ1kJF5eG70ZtvcqHHJz0NlGl9GzWnBXD09LldNKbUsas+AqNlsT0hce
 1Digif4CrPFZPnZ7WGJJyXalFDe76JgordPX3SnpIZ6pzGpXf5mC9N7jExuNn16IqZiMVQhydI2
 j/svuAWrNCsfE4KA7uYNhnpMMjujYbtKD/sefVamoFzxeLTaLC02Jp9xR0r4TLmUinwAB4F0Pc0
 6GIuN5bDD48UFIRFWUwgcVzbf7mgaAMqxzAmftwIf00BCjzsIaNQ/DHTBgr0+9biVe6u2opV/Ke
 cXC6rGufw82Le4TRNUYkwZVZftbQLOlZFF36ksfK0B2JPE6LKlovP7QIcImQ3VyfVY88++amWTZ
 8WgznDHMgKuJglT2K9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040019

Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
domain, preventing it from accessing BAM descriptor FIFOs allocated from
arbitrary host memory.

Add an optional memory-region property to constrain DMA allocations made
by the BAM DMA controller to a restricted DMA pool. The pool is allocated
dynamically by the kernel, so it is referenced through memory-region
rather than described with dma-ranges. Access permissions for the remote
execution environment are managed separately.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Changes in v4:
- Explain in the commit message why memory-region is used instead of
  dma-ranges (Rob)
- Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com

Changes in v3:
- Drop the example changes (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20260920-qcom-bam-dma-vmid-ext-v2-1-4dbbff0e57c8@oss.qualcomm.com

Changes in v2:
- Replace the qcom,vmid property and BAM DMA driver SCM assignment with
  the standard memory-region restricted DMA pool mechanism.
- Rely on generic DMA handling to constrain descriptor FIFO allocations
  to the restricted pool.
- Drop the Shikra-specific BAM compatible and all BAM DMA driver changes.
- Drop Rob's Reviewed-by, as the binding was substantially redesigned.
- Link to v1: https://lore.kernel.org/r/20260714-qcom-bam-dma-vmid-ext-v1-0-cef87c57b7dc@oss.qualcomm.com
---
 Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
index e72adc172af102d8f400044ea0dc32db6b2365be..b7b348bf6ae2feba32ecaf17ca8696817a1ada4a 100644
--- a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
@@ -50,6 +50,13 @@ properties:
     minItems: 1
     maxItems: 7
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a reserved-memory node compatible with restricted-dma-pool.
+      The BAM DMA controller uses the pool for DMA allocations, including
+      channel descriptor FIFOs.
+
   num-channels:
     $ref: /schemas/types.yaml#/definitions/uint32
     description:

---
base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
change-id: 20260714-qcom-bam-dma-vmid-ext-8a3bd3c5c00e

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

