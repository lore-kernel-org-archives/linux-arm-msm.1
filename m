Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644131;
	b=DJ1jTXNqGjmL5ujynYZoDsnfvr7Z7lxrVTIZ86fYcymKcNyuCAUfiO/VZdhdDyY7gvzk
	 FYappN0HX7tWFsi1B0OqkJYlXRe8xdMiOevgcNCAaRcceuKEJHRZaQes/RLorNJGgImrK
	 qLCwxtQ4yQwS3Ik5YJjW5fAXjL1b8aYT5Qa3FAuFW6z+ZyGDxxrkZZnkzYwv7izXvy+uA
	 7w2UMGfTY+ZllT88nnMfzOzmjfmdBYjhdhbfrxrjDMpNf/yfwruwbPgYr/Zr+1Jw0HWCw
	 0d29nJhyFGuZHvbqHL/JnoBAGqBgG+Kx/8RFLq5ysiFW/+1qecEnv3ddUlFbXAu/cHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
	b=e/V4z2v9wvydYLZ0P56uwqrRpR33sxlbCwVp6Krvnk3z4OZzMeBHjxLsM2vuUZFBfZMf
	 wcMRoK8eN2c72WyxxwCQi0CwI5a5YXxVfdiaiXczjp+SYrifsUnEzVVK9WZgJwjxmdjUc
	 09JZp+xxSjJQvaoKGOUpw4HlT8MAChRo2aZHK3PBQ/X/60Dz4u8SgChTc2r4bJpnFWOV1
	 WJnpqvP399Vcdclo9cQV0hgKqhqtIHWbFWArU3wC3y4jDO+rvqZiW+gRPxBDQ1TP6WG7F
	 VF7Ymj6fDYlsAAcm1/mwqEBsrxinP923b0uDXhsc9tW9SMDRo0ki1n/D3xHobFnq5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D96606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alhPe32Y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQps73676545
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=; b=lT1Odt1L+kmkNlbX
	YMo0ipBy2ZBF1v+nmySqPhm4O3p3YskJ2me7TPF/+01p6ZPxXSy43t4Os2JpKen1
	YBEWUXShkimkY9jaPYI3FPwiAPBV0EnusbEkEJuq1BJM4dg8o4BUx4YQ4ZO37DOJ
	hALQkZvH5UdaFFl7d8xztI2IdrJXaJI7ohvNDDNVuS0z5GddHtLdKX/w2edKNpeI
	zXllOqekpkTLgYjD3U0FFjgguGgVdBvzg4phN8Ie/ietNO5C1jdwIu8n5Xx9spS4
	xyc4AemFyN+1c3Q8qeWQM516WhcEePoH05xLTt2wIFLWx02rjkHJUttxlH5bR6GR
	O55QlA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8ypa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so984752a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644130; x=1798248930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=alhPe32YotDvJ74MtTixga/nNDqpRjm7c3Dh8FDTT0X6OoUM9QrKvgX2xn5J6Ypq9r
         p4R5Q5ZTJP4Jh5/Wd1HytR9ev79+/wzIjXD/8OoFXALSv2JiUHi3LyAWeM7Zt4fJRe2s
         8IE8GisojgFTZnftDxvXcQuFNviHgew0WcMKOAOTUo6Jo2ZmTaWiYRxprZ+iwER73aHg
         4fgvD+C/UueDiVwn1QVh1rHx8lU7R49EDHfUTtJXJJEQ+fAbZ+NHc2Pc6iUTTSbL2GVV
         jOEDcM27UFjpMFmKo+xPBFMu+mQcefUeAV9/s0AkAKFvP04JcNj30XaVW0koW0EHAfaY
         qpRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644130; x=1798248930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=SL/5dg+bEdkktoium+VodQ/0YN+XA2ctO/4ch0ch3iwpuHdnwPj71lHFRteqP0fgo+
         ueyJetmLlHQ7lfvjThYYT0aSUShiHREAq37m+P5ZKrcT1/z7jsoLSixLBmg1vFmuyAcS
         aOdXM5CceYpmE0Xe+bST3iNGcSToDue4wIaNqOr3mLl7CXS0JnBAj+zIPUr5gVPMQzTa
         kfsaz2Dj2W6DuthBQFsZD1EQ9iumFSEYXz2pl3ZdZT3c74A3ocpUqVCLpEYgFp4lIFQn
         vvxyvTz0LPXGhJwMlHNzOvnwrDRyaE1NO5pGriCy3ArL4/2IdN04z0nqlPWf8U94GfUK
         rrxA==
X-Forwarded-Encrypted: i=1; AL+hErGDgGdLs6jfuDsG2AlXw5Hl1DPRqtTteY633nnx7wYVRW5HF0hWoJlyGGbldfDKnTDgTCBPBw+q5vX+mWo9@vger.kernel.org
X-Gm-Message-State: AB4q+uHFMnYWwy02877RSmxsBO2vbPhY/ddMCxmw6Xj0BNRpDxP+2AYQ
	w2VoDqoDi610XqinItqaF/8DDrcwopJGnBON3EJAfwwtbGqn9wLjzf1/i9iucfwM9OZRjkCq1o3
	wqhkiTFDnoukUaScoKbdts6UfuxT9kvvclbtdY3Hjneu21P6dKfwQDlUy/FmefiFNtyUC
X-Gm-Gg: AZFdTZfY77W3ocAJSJ15uA1YvzxdAa0gwAiz/ZDXNnWt/B/Jv6yzxOpcWsjpJgWAHD5
	FTR3jBrxbWifba3NMW8ITEVr8cEEVu7aT6O5KQGBdq4osY7eN+5fOQ8Subn9S6SpsYdWyeoMCae
	beFYoOeo6cCYG+KBtMlrfRwse2NuKiL1mFwteCrBzxcJ4+Fx0PlHIGbAg2OUv9BIbm7EwXZUTjl
	RQKZfeamU78ExUtKg+K7y4EGJ+8njmd6FUwhPJl1ERk54tfEELArLULUADRgEgC79+fr9V0+CIw
	fQlpctCGNk9Dqq22XgoB1zdHGvQ71deY1MNQO2Q+knJwViJxdfcE5QkoEhRqH2TbrXjB6ab3ZMT
	L/tuyu1v93FbbYOjDn3Tm24y/ZgiWc3bKzuW0a/lJ6ygL5jOZ5zrqnuDX/Y4D86Br6J1Z/Ei7Bv
	EvRL0tVJE35l1Fwq8Jh8Q=
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1193031a91.44.1797644129747;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1192997a91.44.1797644129280;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:42 +0530
Subject: [PATCH v2 06/13] PCI: dwc: Preserve glue-provided eDMA HDMA
 channel separation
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
Message-Id: <20261219-nord_ep-v2-6-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1352;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=f5KfoZVwc0jh8Pqm82qpezqij36eguXYghN0d5I/VSw=;
 b=eU0NRfih01e6WjYeTiHw0fVn17dp0iPbWY+1WahQzMLGIlmTL9ta07ISuuu5tF2651dzB92Hu
 /ryz+PRU35OBctrp9mbLC4ynPeJ7K7kmL7W6DsAy9mLsYSdbYnCnz5H
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: 3uRKqhXmor9Dgt7bqUxJ2wYqxWQXaFKx
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25df62 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: 3uRKqhXmor9Dgt7bqUxJ2wYqxWQXaFKx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXwMk901buBVQE
 TgyVgDH7ki9cURSdPSpvNkNAM7d1PhmsVKFIMq+ScU7osL5dZpLwxHgBBYAMbt/x106w4YW3W+g
 tvJvn5Zb9O1BJtq3t0wvPexK3URKmjQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX3pPI75ReC9oG
 SXF4Cl40mcRm1u1UIHPYKCpvNoVZQixq4r3/ejNqzZuRQXG1/MaMe0qDLw3Oo0WTAPi4495vT+B
 a809rzDJtIA03GDGDQnPqwfJE3Mj0r7TGtSvyZcOaXfEJiOYo+DQPHqrJ06qO3ZmyAHu68nJ88/
 JNh5OxuSdzeYA+NhpE6H8lZkoT4dH2uT3NwqayA6i2ou3rcA6OK5lIyyYgTqlHqPksK8mlUtjnv
 p6kfxITC8lzKPV6eIT5vqvVPA6tY/43mbmpzIURI02AhzCDPrsegukUhjHhtJMttAinNKQS9tyW
 yKP0peyjtiDcOuFBLN+DqS94WPUIyyLaRb7cN7RdEy9e7sqCP1+7KtzXlGZZe6vNSSMl/hN/0os
 M2MOSQCrWYYPtrAFMJa9VVFC0E6OhsbGsSzkt+tcJs0dFmANmT7HXBE/fId4+8SFddzYnWZCjy6
 AmiE0/vB8x4ZH4Ua5dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_edma_init_data() unconditionally programs the HDMA channel
register space size (ch_space_sz) to 256 bytes. Some controllers space
their per-channel HDMA register blocks further apart, and a glue driver
knows the correct separation for its hardware.

Only apply the 256-byte default when the glue driver has not already set
ch_space_sz, so a glue-provided value is preserved. No functional change
for existing drivers, which do not set it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index b38cf25a8435..3c203d93d4bd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1042,7 +1042,10 @@ static void dw_pcie_edma_init_data(struct dw_pcie *pci)
 		pci->edma.ops = &dw_pcie_edma_ops;
 
 	pci->edma.flags |= DW_EDMA_CHIP_LOCAL;
-	pci->edma.ch_space_sz = 256;
+
+	/* Default unless a glue driver programmed a different separation */
+	if (!pci->edma.ch_space_sz)
+		pci->edma.ch_space_sz = 256;
 }
 
 static int dw_pcie_edma_find_mf(struct dw_pcie *pci)

-- 
2.34.1

