Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871740;
	b=Q2SZkRnO4nk3ovmcIAGVCC3+NtifxZTcv6f6YA44TtvNS9VsseiYGVcILe56Ms4ZcoRQ
	 8yYNyWGQj/kAJTiW3rHbGPTEYen3ahczz+KCQZu8QNWwIfXQ4jwP5joYSWNjoGAo5G55L
	 O8ZVuJR4xxx9buI5+FkVi52xxMKcaWfKLVDpLKZj5wLbXMjwQF3ZntBWqm24/s8u8HzSV
	 loJkQGUKMtTBCSWVaD4eSrYsi6dnhXwhskFZGGnK+XzSp+wWaCKUT+1zaMg1rGvQuvIhb
	 ee1i9hKuCU2ZZohbgp3tthUlI8UlXwjg5I2RYi+l5JVa9ZCuVQCgaLVNBkWQvfyav0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
	b=esK4aZqqYqmECyezUlWeVIqAJsKeoAosAC2mK+YjUuqRaUh7RpVAinbbnpNHXxHig6Oi
	 S88Nj9l+PTPBFVClv5urt7yEzse/pV8mlaKrNE/yY1P+C4YLF29alQkZHn6OfOXqL4CAZ
	 5bPNXAOaiE6/yG1M+wXyR9uCEN3bu5oiX9afIN+GBYYWsiM4hOrS4QK5obb3QZSZEzqry
	 5sQs3o6Sr3xuu1zZ0Mo87LqnSSNZe9kA/06Be1J+IFkpteDcFH42gt2wE7p31vdRsI4hm
	 MtQb9aEp/Z4/ZU7Y8ot1b8c4khnNblP24DgJ4DAoHHXUvs6MtbV05p2ADGRJatcVw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07606606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07606606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQSvk2416477
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=; b=cwVVZoSRhR0y05s2
	mFecTBpMdqckZDV9FHPCwD2UXngTpUSsko5f1Rw1N9a4c3OP7/FGievqhA4eTO5J
	bM6e8lWOEOimZ2fgWWc/hhcoFh/n1/wtMlX+MIGzYl2xibxDzIZxmghISg/4/Mo7
	ShdK9a7LciiELoN7HPfVpcQiZ1ZbaDcb/wCq5SJnqTr/6AGXxjWL3eUytbV5BcdM
	DKNAkvYI16Tx1sfd3CjK+uKVXAO/4dx1FVF22ck4JscCHzsSWvd7g16Z4qr3A0QV
	vKInBFkosPfjMFhAIib+AeZJMHeTVKARvUQMcJ1+hcHnAUYdRvUSYUZTateetjvd
	9D5K+g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhjyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:48:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso34129565ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871737; x=1798476537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=TPjy7eEAV3tezJ78JAyuqCq40j9Sh4LRB1WQvsGvhRCaw8wKP33Ftcb5sRNh0HZTz2
         I0ON6aR8qh4acVHf5nT6ZSI+lWq37fuAiJKojMngbNToHL2F72WCvZAC3UjudTQMBFHB
         TF7xLwXCQ1K3TI7mNQfjTeOuwc6xu1q2UguNyq+MqgfcdEZLqPWhTNTkNJK2ib1dUO7I
         Fu/xvwTh+0ox1yjH845uBAln8fgwsk4tGrD7Wj2k7et9PXHRsMiHM1gY+Vhy4GmeAjhQ
         bV8KdNbhCXxGnPXdeye89chfeUPw0VHRWb2GqscqscVzUbvJ1aHD3cc4qSWzAXTr3HEd
         t2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871737; x=1798476537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=ASUx4tGqJVDfG11qvbJWUgFfgPVo2QxtGj7VhoJHyjvwzpv7VX/IqwX1/1e7UYGn1E
         OS6Y2RU31GluULcCBAhQIAHvDH7MCDAxC6Ge4ljwmScyFtU8rQPiQ9OlNVseeuIwnmsK
         152mCnzxjOydUCXfqh54dutmSYvFWhLdnmlm1KLNU31JgQ3ovVjq76oEEHZmMNZb5C16
         9a7JxypC3WTc820tl0HUIZUy4sLTnI5KQTULLq3xim4z9dw71d3FLs5ppMvBdmW9S+AQ
         BRBWUCyjqfWY7EiXi3T/ftoQtvQdSxvvYZJgpLAgH4F9RAZBgpuHHCp5yZqldb2+xcug
         3+nA==
X-Forwarded-Encrypted: i=1; AL+hErEnDJvmB31k9EiAx9bprdjuKtzeBZW+lDbfSspWDZdAA0Pi7YsmmYCd8gl6rtGKMYmsGgEwnusWzsxQLMsd@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ9GQFh+QJxI99Mjy/X3kYIftd2MJoU4vCnyIm2PKp8CzwIo4M
	BHlZ9KQfIsWT3QCPUBw7ddl4UG13CK2ZH5yDTuTQzIzZ1/9rDkb3fyQqo0VmHV7Dl3dFgQZIi+U
	JU0/e7mTPM6Y9DS0VJQlTCqYBIj3MxfkjjVgeKHYBNC/YmYBGgswoRJfqoJfAUWwjdNv4
X-Gm-Gg: AZFdTZd/SliKq6J/9/cxt3JLGEW9sUoaoZQL3UcAZ2zVXPnCeKYc5pV7SMyiyKOeOvt
	b+8AKZ7yn5rno1xLaD4BL7nxqDhndc0ygTQWq2bJVB4q0DbaPRnHlyPHaSQkRCjZrhhiEnmitTN
	A1WTZUTFOjeSB5OSWzQyC2AL+ktUAQqIosU1PxaYi22aUCZWDTgzVNtkZraIO11ASOAZhFjJ/i2
	s0JdBMOdOZSA3RYGcAg6R9TFKKfOuvEl1w7mc7LB54OdjvTqWjtzmrH7LH+swyYof7Z304lWaZv
	qIwMDAD0D2DmdAlXqmcMU8GlObQn9I/2EmqXIwZVHjIsUfn4N6yWWx/X2H9r7Rhdxm9pPK6ASUV
	Teufj/RaZhyzBea72VhmME7GU1Ak7O/VpFWzAvxa6xEWaOB3enofghY2tQbXb9d6VJnMRJYscVU
	Ak4rjOSrrqsuQnp25sxw==
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58129075ad.62.1797871736860;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58128765ad.62.1797871736364;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:41 +0530
Subject: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1187;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=Wkw0GjcT9C5EaD4kzwgGfBqTlQ0ilA9dEqxWq2tcohg=;
 b=xQkLa8k77e4M2Ym0ZM0vULRVHrzV6m7NmT8iS1jwIZ2s2exvgYHfTcblROHHlLoOW1vGOMuiQ
 m4ltfAznvcnBimNOkxUOSLbzHtpaHQ/x9NPAVMQgtMxLJKp0Yxk1Upl
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b295879 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJPkbW-hM0J7YKTAkuwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: N5WtcFH7ZiuxsdRSJ355qZpwLPJpiIw_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX3SW6+/iEVDWC
 VSKaPfyostyErNTP/MqfqBcoLox3rsCJIaepiW6g7kld+ElD8OYQ8HB/sWyOS2PPS+UXyjtPgnV
 jmSCy9GRib1xQncuPgxavU8oLbpJXv5gcY8SGMSw8AuJqmlx3ETiJphddPC+w1esguX71idMLJ5
 Z06cIxhBsAkUYxbACvtIp4ZoJ8d4ZUOIJCdk2XqpaxSlvZFftJqR4Yia9vVF8xkHXZuj3HycaOh
 gU1pIYU7i4svy5J0wMRy7AN+jYUzJn4aKW1EaJ/6uypx942708C9hH/c0Bnrv8njgUG1t8D2zSp
 +VE42zpCmIWKhNn7Y9l5ysTDPEpEU4TdmXQSWQeQE6r8IdY1xYpGjR399dN2pZNgpU/Iztc51Z5
 cMaGP8r9DtNPIBHHcScff45Tcleg2TzAhv3SCfRjSd736f8rtvCGCNVZ8QrqyijTakqmxkDzqDj
 dZYD6KOSx0QYeSQEh8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfXxhwqaXEoy39A
 4idG5CY3X8F0fHLzI7M06cJ05M8NewBd5mGgqKRPdKimrX6kLtwyRM7DthJbLRdDASfiYoH9GOT
 yWqZg23N58bna0OOKrNlxQHIKJASF1w=
X-Proofpoint-GUID: N5WtcFH7ZiuxsdRSJ355qZpwLPJpiIw_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040

In addition to the eight MSI interrupts, the SA8255P PCIe controller
provides a Qualcomm-specific global interrupt for reporting controller
events, including link state changes and internal errors.

Allow an optional ninth interrupt named "global" while keeping
existing device trees valid.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..fb99741a1e88 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -36,9 +36,10 @@ properties:
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +49,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

