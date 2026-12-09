Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843901;
	b=g6Uu00CmJB9Y406RwQ2/vTJlr/aBIdu58x7S+UgtMqflhLxn+Lj9lAzDXdSXbNLuRxG2
	 zr9Z1ctsZTu2stSmyDb5K3tf/TlZaAKcA9iG1P+LtbRUdCOwxblJN1MZ1T7fikJccnXPg
	 0RZ+Q3iVlXbC9RGgRA43uYFOynmNonwQkKP86CowVM6oM2NjedtU8bdAmWPvE7Ky3qCvB
	 z2Ic5Dg0yzU9blxCibGN/VLDCOpyPQ5TG3pwZfRdUurDEfcxrI5lE60rA4Ou5f0QjkYDZ
	 qyKQZaIX517MAwwLXhJIyIKXNaorUbZSXnH79cWwlJwKQ6pCGJekXP9k+lqfk1rU7nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
	b=T/YLJxslDnaVm+swI8vEOVrcZIFPAMglnRuqCfKn4oWUOvTss6QDujkHPYj5/VFvmmna
	 QgSqmjBfZ6smgRFetMZZH4Nzwi5iLnj7iW7JyY8FKA+t+t2/J1fT35GIJg9RmA7OVuDqX
	 XFe+e3OlRFLOd+8I8XYjySQYJ6HWuBYHYh/zWiTocgLnOut8yPFTmQX2nAAYeNClTCt1u
	 d5KeHX5KtFopbhQIsV0gMMG9OzxlVWk5bNaRbA98CcD40Tind0wcVZD+XbrkJ7V1c+Pjc
	 VApkV/EsFDQMVEQo3ffOy687VmjEQ2eJiRZJGtfxshdkI+xKFwR6W+Vdy6JaVPZZUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6D1606A686
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6D1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FnfR8715147
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0
	EratSuAI=; b=BqMfeus8LXj5kJQ4VX6qmjETiAO79cKfdQlEaijVoj0yxFZsvKH
	8pDcdAkBT4MspKi0/NQj/+nSOs5Y8RUNbpAI3cIWWohidoaNgKCVlfPsjsU6rZZM
	4j0BpeN+FNA/JQ8I7ahwyot657TRikkChsd3bMsktHh4fGhctiT91l97FFjpXxiG
	oGOyByZgu8d4+jZN9sY+8wxCuwF8HxoNCr/mXf7DgFMW70bsotxF2GdglYy4yNEa
	Gq0Vi0GKXTz7JwcV7XmXZA0X2Ts+sfAuJHBT6DgjeIW+OUfsX2rHRYHKcohllTux
	Ry+HAIzrgAwvcYlFVN/gI0TdQZzRytSk9PQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a83x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:18:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so873968a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843899; x=1797448699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=d9DNrgQAQjznHASClBEfMnpcF97FDsYdRG5xqoykER33bTGf1C9ANgNoBk4eENnwpc
         GqypXN8CfxoCrJZCm8lqC3SoMIf/AMkPZkJpMnQqCof4f++T9ON6xic4U2ztzMxbC9co
         JrK8lL9rNn2DcDlvDXzw0SExZ3jGB7/ubz5NCIApgmo216e6FMWwmoD1ZVgUFi+qPQto
         nas/QV/mqBvRaO8/SYOh9BExdbPtesrIPIWnMxkJCyB0stjoknrEbzLv7fQVAA2apO2/
         Q15v8aYAgVJrLXiiIgz4epeUqHby6Zm9DJSaqLA9+ZA/gnWtrrLYeDBQZMjNTKfR/Sfi
         APLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843899; x=1797448699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=mPSE5yamJSI6Z0Sqz0K5HmdnG/gK1fSXbTGyKEBInUHJ/2T67EAODSU3w1uiSr61az
         S0ASjR/cIaN0WjJyqjU8drkZ75cE8q7lkfpLAjmaAxqkBtv5zWstP+bRjuHskt7vjUCA
         EYCVXFMz+e9iOgUUOMd1PMx7xTX+4duiYjs9v4CPF5zhueS6QWfIqJaJsL/QjS1CBAIS
         i7iE9DP9An7p2yQuNv9wGAC0aw3ZF3L3ApV0LqW+2iUVdn0yVQzNJqfc5SaQZXNP+5/h
         OjgmRiXmnfPNOm4xQ1QvWGprsSSXxzkotLYIKv/X+ZgYMzq8DjNnWKw5ddPicMij47OK
         eZyw==
X-Gm-Message-State: AB4q+uEhP1RSxWVma6IiKKxtFAKY/5nbSymCHnD7vPi5GfWecKZVLQAk
	C5j+Maq5Xo1FwBNg9Em/RyDNsTisylYIdKFGWQh4JOoerub3KIzpPX6LiLM58UWxxYVGzNrVpb/
	okMdjv5BDM9MowYSjo89hMhhW/kBhZYMSV3xbBiojntHiQPNMkhNaXXxa0T3K6cVRlMoJ
X-Gm-Gg: AZFdTZeD3GDHVmH+RexzGNpDSAwXcDOH5IUPBLNZyLTa6T2pq9KF6RDntFZQVnEwNe8
	RK9bS8oj/OGXaRjC7moNPEqK13LfsQDvi5qTYoiIMa9PKa1/GAh5So4IKnb2fJyZKbNApqMejQG
	ErCsiaeQcnWO7c33i8SsibVwDCaAwIAn9uaFOdYajaFE+ckKSTF5ERMXUhepTt5V1V4mL1ruDA7
	hr75lYs0v8GNvGkVURXPpv3EChDTuzRa0NqZ9BsHRwq6Yvs0OHxZBk4/G9Gf+BFrdTgBPqitj7q
	N1R3/Ppl8nW7yXVS8CTJAgZf9vN6cmIEMTPPmxOZBTmzNCF7Njdngg4D0lx43cx7ut/AhGVCRnd
	bTdYpUA7UwYG9J4jtvBRXhzo65nNZEOaSKUVebgyDif+m1G7cnOX5yPbmQ1ig5DhW/kt4k+zm/Y
	SFQitXAKd7t0li0971SVNdkYVsdfSwACS4Dv5BKBcVZTXhfY9c7A8x6u0=
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605160a91.7.1796843899110;
        Wed, 09 Dec 2026 11:18:19 -0800 (PST)
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605133a91.7.1796843898506;
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d214ed9sm524387a91.5.2026.12.09.11.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Thu, 10 Dec 2026 00:48:12 +0530
Message-ID: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: UjZ9ZL7BujyHVQ4Rw8td7oRVq8iW3PbH
X-Proofpoint-ORIG-GUID: UjZ9ZL7BujyHVQ4Rw8td7oRVq8iW3PbH
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a97b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX6TWgsyPFQVwe
 LlIhcrVzKjHuP2pk8ldtmGpTpAIkEpRNc4wgvdn4ft7puW4XsP5UTHv0Hmb0KTBRYniJ0nspAwK
 JejDBZkmXaJJMx/b1yGyH24wP1BARks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX/Z6g1ZZMfxP6
 gyXaTH4ZsV3vA6v2V/p2Yv0AZXXYcCiDz/WKoFIVvOtsehQn757xU6a0NQrPY++oD/YaqD9tdHD
 3JdFWivQmFTN5qjyNVDkvj1d1l3y4cG2akO1ugYCpisE3qPObrPCTmNtHPXf9hbQcp3NzkEnH63
 pBCVRhLjDF4n5iyoMgztQF47X1UF+q8vq8wkHIC8j7apYCHgLwDufZ9bJc1PXtkx6qhi+X5g9BW
 AgeBsI3Kx8+ZJj7SgUGpF69OReI0A0k+bpZa+gh1Wa9ZGOozjJqxytYFPaB2VDq+RLZSNLvtG1k
 dnYQW/t93wHH4iIFOCtQrGDiOXmTPN/OGumaPVIMmlg32F2Kxbmv0GVvws2eAfQnGH7gMnq0ZRC
 Mb2FY9NBiZBuhVef7Yb95B6lUYOxEJ0vXjhw2EGrOjvxy3XSORyYBg+JgSWRBkL+HfLAO/L9QgZ
 uPTirNOEWIRRB4wOzMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

Document the UFS host controller on the Qualcomm Seca SoC when its
resources are managed by firmware. As on SA8255P, the platform firmware
implements an SCMI server that manages UFS resources such as the PHY,
clocks, regulators and resets via the SCMI power protocol. As a result,
the OS-visible DT only describes the controller's MMIO, interrupt, IOMMU
and power-domain interfaces, making SA8255P the appropriate fallback
compatible.

Like the other firmware-managed controllers on Seca, use the SA8787P
part number for this compatible, as done for Nord with SA8797P.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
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
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

