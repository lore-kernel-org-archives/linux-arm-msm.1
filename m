Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118792;
	b=3nCm0K4pt4q7QnSjNNYmRlpLFE6oDu1EFagA8nZ0xbe8nXlxjtJRKoJDyBGX+FyyoCTm
	 FGBH/dSyMVCadLU/KU36ItLFXPa8b9tCoDNT8VVTd+pv5NGJTKNQTeLNTQbiF2/9qFRt/
	 wM2F8VGWrvjPWOikqb9PWK9rc1C6iJV6eatYUoptGCwuC6yI7VC4bQHBj93P8dANnzlZC
	 V+x2powwVI1ds6qojkHtVrUxCtmEb4SGNqYuMHgVatXYwDrcNv2sb0Qoke/UCgt0dyARg
	 RLlyG1z1zNwg+E48RkPPOtl0bcCGsaJ0XnP9D2Rn8wb4TCa8OmQXZhNw5v64rywcDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
	b=pue6HDeV/cUGVrmxlSTPxxgYgAStwD5LqnPErtVIB2/P3adDLeisE7LCIZhw2cwBb17L
	 DMXbETYzv9o+ISfoo/g8HlkZqr+p8ViF+S4syjjz5R7we5TnfRpSrz2yMEU4Q2hg7gAE3
	 CM2o/6uW3pIrrMgwH+7wiYNGzWQo+kiZ3tqDhRhC6yWggqE4EpVvH1h/mN0MNMrAAP6yR
	 bVj5TWZgeEIGbix+Reu95715yOuk/VjWc0mgy+bYgqc5tZR9pttNxdEm/ywniv8CeMaOj
	 Epyu77WvB1qw7Zq3xB8N5agcEuUNDN3V2y27hgVwRlWXpspYxCD44/f45sdhvF/zTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EE0606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3QN12701791
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=; b=VARgn06uRaZ/gtV1
	1liLjAa4OHHdQy1D3fy8Djkzij0r7sc79ULp7yJrtQEWnz0lfttGrRjkWSjYlNzk
	zDuwfHp+X6r1Ez+jmtTrnx7GNA5pe2MQ2BPZWqzri7K+eS8c+qZrlSMBaSTk5YmN
	M2zwP8ivzsK4UgMatw9JRELFyU4GJ1SZBiFpf2piHUiwCz6E/1AJvKhFOgDozjNJ
	q7VZjoLK07psUVXROpd4jW5YfxN13iPuZBn7NbR1+adupDLmIuL5QrJnmcBHwNPZ
	rvbi/FqLZwqkiMAc1NKsjZEhkYqlPL3K/+PD15xQuxnZ5AIECCA1N6zLE6PeeUF8
	GiksCA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgexy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso2529363a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118790; x=1798723590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=eILknhOyjIv1uV5NgQPTzSkau5KkPuUC1+y9Dcb8iHhlXI4X+ltFKsYIOnXDr5RBNG
         uq/zh6g4wgfA73vOXsCzwMuFBhL7j8wk75UxoLnMCJ0DUDmlp/pN6kVynb/Jn58A9QgS
         UGxree81aTXC2R4TckCH6ps5zSUvTYV1kFPWJc34ZsINsFpo0qUyKWq11iNNE1P3GUmj
         tjLQMp5ay+3dGDUtCEcR5CEBUXs/gj+xWAUsIuhrqhudsvqA2PQDv0Wz0iQkeYCvWPAP
         iG4t2DUU5AfFdxAT7T9+fkBPAGPhYW0mYgQSkJs9stIjuqX0rvWZyr56NlIpVaLagN82
         IlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118790; x=1798723590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=k8YgrWWaNe0NJ6Fii3USobiIADfPwcSNfXfInn6bAv3JYUxdHzW4yHPS+wD3GWgLO+
         6LdcH50vBJwxDPW+LyVxrqoUXDQwqnlaCNkmcfD9Ruzggss4ZZuv0y9a6VtLvQn1LVKG
         AK4GHJ5LvwNCn+MPCAZjq9bD8ns25xuj35QPGdikzk4Ju4Pj/aTp8s1MIwpp2E1etn9A
         GWclht03Tg8moT2EY3MVcd2l8MIbMBkDUBNBIz0IJm+kRAJKHlEAI44YE6K7ZxN4mYeJ
         TKA/YqU8hKjzRtzQwL44CwLrdq9E0xENxLmPeK5BkGFf4CpgD4B3EWF4Mf/4nqI4kdIm
         G61A==
X-Gm-Message-State: AB4q+uHdhkDZvUwrHPOYaLG2c9uA2yHPaCVk1yDIoIHxrzcTqvThcBGS
	1BLkecEfdd1ucEMjRdVx8sgD+W+hih+rRs/cRB/ARngLRHZQD78xy7zLiy3NQY8XzWL/GidT3h/
	GQNYzmge2/stQ823mZ6k/XFcVCsfWeQB4enNMGrcU0flH0z0AiALGraTMb3BCRBn1ijRr
X-Gm-Gg: AZFdTZeQw6CQ9JXQS9neqFZAawntBkccDQVAM6JEP4P3HPdQAcUY70Y96L7Q9KhG0R5
	ujNHwoIK4wWQG7SyE1dnoCmQ3AYeBHnWT40R1GQJG9v9Ez2EfEV6QUg26YT+qQHoy/qrefSj0FH
	MEP5VEITdZFzjiCE8SpcXuolTCEcsgVCbeJffmiKr8YNioOApE87QSy5dZs/au0FNSpgcWEzl82
	tbEmzYG3egll1WkSPh+meWdKParTWbMCKy9OlpW37hsiwPjb7KZjYXMgR1ooabNilaAudeawVrI
	uQOnKjj9nI/eHAUnA7oJn2EkWaiOQVEL376bEpmUzlwzNmTT+fvNX1gZ9SO2z7rWjTVLKdBE/ID
	zniwYpwiE1XzG8sUUK+N1OAgAP8jE1ZwxwaeBUPdJ7xArSqa2wfIr1DVQlezXzxDQkolaHp2zFW
	OnVMjIBuR6CSJiJSucSf1hCfodDg2BCvflh8roRETC5pIFDKMmTDMhmZSbG06028mwzwqbpBH62
	OO5AIfrKw==
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392388a91.10.1798118789583;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392372a91.10.1798118789101;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:28 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:51 +0530
Subject: [PATCH RFC 1/4] dt-bindings: mailbox: qcom,cpucp-mbox: support
 multiple regions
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
Message-Id: <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1390;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=cerU3WNHrkVxmgNRLAailYqMF3iXnXKyjhX1Sz+opdQ=;
 b=o8onMG0/fFkDiuzmZdPT4Ky7uy9f1zD5h8FEayZmOBOH1oLhaE+geKlaOJ4b5h00TYnhrJK1A
 iQCHJxy6yeUDJG6SMXgJD4hmslJl8ZVXxz7d638nXR+t5IBQo9c8OLM
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfXysoffKPapfy2
 ZfGXwuXImc6gWO3eNEymfCGrU9v+RNCCRMwCiHFVCx4EuIS2Y+5eAQRqtHuEpsFkCJ92HCs4/Zh
 emjhbXwcwvqxV3DnUWpxy2Fwe66J2qI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX1IlqyX0+YZa7
 uvGLUG+XB6RLAA1ONNAdUTKYMhXJ10Z+TO6YQU7ajW1hjnPPfs02rLY+J2i4C7h7UVPKMMrmYRY
 V5nWf//9CySOH8wRfoPG7FnGQ7ElWiLJPlNiaQzbV+14jJiFppmHXlBkMKEiuinG+vOsviNnqVr
 jGMODfeIDw/fXYpfXzeG2PhZAlkVQwpDNS6nJsxZQpKIzwUXEHAKuWWZhwQQ/Iv4gxwSLWPyVCV
 vw7oeUGZEiF06zobUqq8oB4137XcQHvf7vrrs0Q5iImmA90Z8L8jNvvXAkAjKukazlhY1LGfLI4
 EKECw5ypPSN+vWr4ZSjDk88a8oUQW3S9+dG8CeYePlHZQgLluFTXxU8vN8ET0hGwWMUmabJa9nD
 GIqKINbiPEKNKdxdvK75WkCnXkuzWQY/PsmXuuuSQezBYhxPGiwGArSukdo/otEkecGhvVBy4MF
 G3oAYdQ1yml3bYDXPfQ==
X-Proofpoint-GUID: CUps2v_Abdmd-1cDCn4UJiwCx_7Kb2tV
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d1d86 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=xyU9riZhwRvQypG3n0kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: CUps2v_Abdmd-1cDCn4UJiwCx_7Kb2tV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Describe the qcom-cpucp-mbox driver dt node.

The new representation assumes the first reg to be a shared RX region,
followed by 1 or more TX regions.

Mailbox client now encode the desired channel and region in the passed
cell value, the first 8 bits describes the desired channel and the rest
describe the desired region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..9f27fe9c0cf3 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -29,14 +29,20 @@ properties:
           - qcom,x1e80100-cpucp-mbox
 
   reg:
+    minItems: 2
+    maxItems: 8
+    additionalItems: true
     items:
       - description: CPUCP rx register region
-      - description: CPUCP tx register region
+      - description: 1 or more CPUCP tx register region(s)
 
   interrupts:
     maxItems: 1
 
   "#mbox-cells":
+    description: |
+      One cell encodes the channel in bits [7:0] and the TX region in
+      bits [31:8].
     const: 1
 
 required:

-- 
2.43.0

