Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217723;
	b=5X1wsf8P3v5eyKIO7XNz337WdQsi4QygcrcXUJDePj6y1Ic1oW45Lc+zZIFsVHLnGmKB
	 N9ZCkKKZnNWlPa1yoh7jERcwmZQEiK1XWILowc5GqXJMKoCT3zo50n/F+GwBla3tRJzS0
	 8t2EOzrhFzxABs7gMyLDKi2IRvwRpBjmENI2Y7Z6+t5kF/ytLmS+SpV3Qaa0P00F5BMXc
	 KLqq8P+kAqlIdQI3qlgP/Q7hP+3JfB4iLzJUBU6IErU+Kxan0OOIAM5MHFLH3kPjFuvoT
	 o5D4IYH0Xj1+lT19g1YK/On73ErqMYTxrEHslGJJ4h8RVL+vJ/LuFmIqc/A4906UBCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
	b=4jVVkBiDARxDg7PHmoT8eWjgZOWAnTymEbwNw//eqljphVGmN/3Ct1tKDl39JbDXTUWE
	 cGuKGjwJ7PK38aeoU+KK2n/P1jFnecgFtxptCaSlWdl+MH34c6GMjy1a/f2qhhYUlOVs1
	 FeHCa5pHpuiyMT8BeII0gEyp1XxtbZP9LKLO3oqFyii5QaX+gqkKJhfjrYZX93Ua/Hhdy
	 /xg/92hxZ1j3VrobB77Tbpi46uOIcwdVWmn/j88JDAMmQqs+yimDH9eC/RTfFNMJzzSp8
	 J3mmgI5eSRf2DnEuLXAxDr0rzNpoptAE2IAeIwmEI7kXCJZuf7MOe2eec8Nd0WuQc5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ivJmVK4c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ayv4QHZw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D21606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D21606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ivJmVK4c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ayv4QHZw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2An3hC460221
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:22:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8R
	cG4RozVc=; b=ivJmVK4cmBUJQC6VTEqZD0kfwcwGebrZH5A79iFEpAvO39ub7wM
	EpkvRU69ICOGqArkAtFmJubTt8qc4JG9jnx+sQeypAtrA0lE2+gAti/+xthcIuOF
	HK8BQRQeKXscJ2jXj/URYGTzIacymxQBhC3Jmzz5lpDJnUDYuynVXdqe0wLE/peh
	uduhMZNG65wnkqcpQ93hU4MSnyKFH+MB0mrT4KLNx89jCp6Urj7iezoEXPhaQEa2
	1/OCVstQ1QRNZ8dTxl0MNKmEDMKfWDHuJhiedHq+jd5Z3289GT2TZNGyS7HdvI2s
	G5fEecJAB8KkfvOXTLhsNX84/gv2XHuJMwg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrhxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:22:01 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-16bc6f3fdb1so9487537c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796217721; x=1796822521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
        b=Ayv4QHZw7qnRCsiC8o3SLJTXSappsfjg+sTDvcY7NPg8Vbt9Yap8nC2FVqHMB8V9zK
         8rE5egw8buqPYpggQ6ih4PyVM3EJi6bfWNeEW2+nRLoJG5GyVLlTs1gTTiQqWQAN9noa
         LZdO68x5VApFi4+YtEYIif2tDg2GOu3bQACJsb5kJsyTx7ewsJOMeAjkE+wEGv0oQoHT
         PuhhEfxOkkDukN8NZ4w5O5HZpjrbSvOswMF6FErOrNjMzLu5Kg0kzem75zJJqA5R1VzC
         KxFDGekisIXRUcJspxTd+PLPagyltshpd7GHN2j8eptTqG+cWhDS1YGfSwoH4dBxMBrI
         bPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217721; x=1796822521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGYnBZddepBWp3LR2WEj6HcqHKrqeL20s8RcG4RozVc=;
        b=1nEOKsjakJASUUyEU2y8ZPvuiIELY1N3A6lPna+7uN9QOxzK4g6PUgUhpbyr1vBdyM
         i51/r/jvSjm1F2vO4NFUiJl0ox7/tscGVtKiT9tBkE0srZytpiRptJ/3ybwApizITl/d
         F5qZtyF9CDSqPOmDxQ8KvAoHSmQgnIrYQXpBe+WsAia3p72EjrUKYUQpEO1Q0vyGnxgX
         ga+Kea85u++fEW10q0bLDu/IO7cTj1bFxLAIcH6zzjhrrR7E4mUpc6GPZbUvWlcibMBL
         iI9RAd2nPby4ek+sNRmyCO3GPZYMQF6JAkR1topu6BjzXl2ufS1Fji4fj+TuB3Gyp8Ih
         yjqg==
X-Gm-Message-State: APuU4Z+MicZQN1qpHZUhIpPI8En57Gf8l0oCtcrFaLiDL363hQRb8sKk
	OPAqlhSCMdOFPxXRip6B0zt92viNO8pTVtRKowV5Gp2BxbfLCHZyop0mF9W3ZBr+YjXKGpXc6zt
	8h5amxfflnyPWCiUMq9rZjv/2Bw6m2xndqQuIzVKyPqDatpBjLZ9BX42XzIjt+tomYPJ5WzeBRj
	bt
X-Gm-Gg: AZFdTZf0yid2N6Ka9VoKmUZ5qrFLb6zqZPUeuPDslOmTAFHS9C8kiGhJb7U3zESNo9A
	Bk+I8QMhBu+PmLUAfo4Pz3TipqURPc5XtiAIqWK6Ta55+GiGMHU5KdamEo42FioH3k5M6ujKV66
	bwCQAHYVu1C8LDEj2yxE7smqrdQk8A73tmOsxxMi6DQZmWOfL/wfDIC1vqczRQhdnStGdsBHIGi
	7oSV7GtGlOcYWgOrxyaEElBSesJG+CK4+jXDuyZKPnt4iAJn91fonMP8JpLf76uh695MESUwMOR
	nigWmXZQGr/9Nftv1UgCvq+NmRNplWzr1wjt1xXYLJynSdRK5JnzK0Dy93s8poStERzyTleP8On
	WhaMk5njyqv9g3gTDlMSFbzSCPrIrKSROQSWbRKLnUUFHy6iXqYOYG+hENrhaJqRWoju0FY/Tfx
	9Cq2IjbaHbdu4H87ewH46x71mz7x2MbrbTrR2oCEv+Rp4eCpXYiaenNwu0
X-Received: by 2002:a05:7022:458a:b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5c7e9962dmr1959653c88.22.1796217720667;
        Wed, 02 Dec 2026 05:22:00 -0800 (PST)
X-Received: by 2002:a05:7022:458a:b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5c7e9962dmr1959616c88.22.1796217720048;
        Wed, 02 Dec 2026 05:22:00 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm90392041c88.15.2026.12.02.05.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:21:59 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] scsi: ufs: dt-bindings: Add compatible for SecaAU UFS Host Controller
Date: Wed,  2 Dec 2026 18:51:53 +0530
Message-ID: <2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: vkGFU3eCpNvHse16r6rD7t9xbOoiKgtv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX1ETtDk2HbMZm
 ZI3UsrV1brk+JyBGVSz+JMwFYdM1o/rcutsxRB2dwbzg7PsKJ8HY3ekRthALQQDsLPHT2aByR9M
 E2YDRUS7ZtcVb/f+u6AVaip4Z/rsfxU=
X-Proofpoint-GUID: vkGFU3eCpNvHse16r6rD7t9xbOoiKgtv
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b101b79 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX2pMllQjWwXj5
 kRmpaaZWUdKWyO77WoRXenAgGRGBc6xuc79xssSM6w8Qc01FlogczNTnEVBS8+zaNz+dzIHZ0SY
 46J8ZljQGnq9WMRyQiQyqu65q9T7CVWicE+qlNVnQ5jFPR8oxzjnVQnitg1uoOe7o3kIUWwn0zl
 tYV08Y1Dp2Xl81ugVA+2W+B6mgKYgV9rj53uiaWTdy56MenEIopqU55l9oenlRNdbxj4IyaW5Sk
 x/wJn0RGHQwAlK9iZ8IdOBt4CfuNWsnUR3IjfrXZ8ZsCcVf8VVETAz9EvNIGmLHKhSfe4i2CJp7
 iw5A31dM5TBnOKrkD8XxJe4NxcSHHWCGsWVI2zqjaErQXcg8fMmBksDlEh+rTezqstRuJ5bxTKA
 F5owhmvvz7X+CV2lmaEALABmflAsxmwbSNPqVR+49nQhziSz+R9vNJDA0Cc33D7va/xG2I39d61
 Mc4a7eRD/iBlSRiSVFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020053

Seca's platform firmware implements an SCMI server that manages UFS
resources such as the PHY, clocks, regulators and resets via the SCMI
power protocol, like SA8255P. As a result, the OS-visible DT only
describes the controller's MMIO, interrupt, IOMMU and power-domain
interfaces, making SA8255P the appropriate fallback compatible.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..499429ec1f25 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8797p-ufshc
+              - qcom,secaau-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

