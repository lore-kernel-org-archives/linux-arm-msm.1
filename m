Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983683;
	b=hoqPgywEq94e7JOmO2B5jNFoL7O+JInWQaiFo1jLfOc5GA5JV+aAPDtLFc15BoX0JqhS
	 qyYgIZHyj+tpU8UWV0L5UTCEcl6xgHLx6xqoQw+bljvY5451vyS+f4+Bz09SkzqHwzMuu
	 hOcQt9KbrGvsdyzDfUbZbt0MmV1X31q/4/fHxN/tFqklMOA58g0Gk/R/teJU6V8ghI32r
	 2tImkm0tCOXE04ElQKqcPHftuHqfWcpAb8KhtK22wTibvblsQbUAVQ28YQoED6llV9JfK
	 EoG7GGOjVbuCRuNQlMkKhWVI2wojPgks46tyAbHmOln0TOoY5eu12C/D2IDj/+0B4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
	b=10epPKrEfnsWAjHneaqkxevkw8Zt+Shyu91Cb+eTL4DxDJwNA3VOKR0/q5ClzZlyvUsT
	 lCm2MlNq7A0ufBDNjYAfg96tozEU8byx8HbKMwZjN70psBgHqmHRKTLa3B+2xXg3tjGlH
	 oqrHDt/zU+LmM4LkTNkAFHsTGvyMNNcjo2VYYbxgnIOPJSUKsZ8tuaOChdE/3QUn0y+5v
	 GCYLrKen/WuZhCXaKYj/eaQtYWe2dlUNc3cW1pWVRqtGVsZxv5EXwlIrPVJ86V0gu0Lak
	 z8HayWeIBlcIAUfnzWnKvQ10APeo/LlIV6LdsAtJvAr12mkvLkxuUzt5U4FT8CQrRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783E9606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRZ33405954
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=; b=muIC+0Z+tA9YmbmX
	fwzYns8mdS/wPpYcCyXJ9IcfbI2nVorXo+AlUPq/19Mxrsz1615/3cT40+3wnR1v
	i+YPQ2Wyb8SGsPm194SgDbJbDfj4SIVNdqu9kfwgqT9BOcjHnMS/cpI/0repRidk
	t5ohlJ/oe7B9DL1i3MpbVoBaDY+qQEQIAdBZHumzuzdTc8ndJGNL3DcoK5t3PICQ
	20ACTLauEUVbI1eN+VZRiEJgac14pcsy6mnlI+HEtuuOlROc9mkDoCTqAgY9bUut
	JLC03Xv5jnW2Nmz7K/qKDjbGYEbS2ixn8aptesshHz2Afi7tKf7QlWM4d1Bkgm3P
	Ww9Ejw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xba1s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so11638845ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983682; x=1797588482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=ELSsu91hICJYXRPSXnS0slHB+v+EUBBFltwS7fIrb4/x42TEunnrhdRZKdKaQK8/F/
         X41rn0zmXzjHiPpQN7EdmBfsjnTANaqzgce5VS1KNqUkRHiWQIpc0jeJlwzFiJM0PM7+
         hlvf5Oq+41ZJnsRMG2HoNBTwoP6Mpe148X1HrDaNZgeyY2xQ8330Ze331OiDCFK11lCG
         SLugPXJRiqrucv1SgObQS0aBPCMgxFQdQaGPBHtNdA74qdJyIFy19jzPtVeJGE/tEY2m
         PxddPPNv2GkKCMYf2XCFULF60NUfno60PSQd28PXdFEwY5aehBVkXoZ7897M1iOSu/Tp
         tPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983682; x=1797588482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=JS64A3dkQHz0Ffht3gCbKXlS2K5wesGkWse5xSS7JD5rpEobHghOO4/TXRv+6Rj76n
         h1+KwOcGJ7sXeL9zkfbFzohJvUlu91lyVdwJQbWLeKqd9EL3T307GMxoVyqQtaJKBOuK
         MwoiDIdTuL8EeXCD7TpM3nY9GAktkV3Cz1juGk9pSXR99uKMteMFHeYp29RM4TuuQ/oC
         LjNkS0J6OmV7v0r1a7x7nIH1r62lGAH4hqYtJx+57vAGJgfDFj0zmaTQYezn0C9qDSup
         5tFJom91/pYZ2O4DlMp/USY3Ws3jJMNn1wJmeP/2dY2Gw4NOsUE9TUDkNdr0yQSi0me5
         NIuA==
X-Forwarded-Encrypted: i=1; AL+hErGVrC3LzQ1215G8idEcN9aEe6J9d66vuezuAKZabFJIn6+tzg3VbjfGhjc5QUXLPoH/+hew7bANEJwVRIA5@vger.kernel.org
X-Gm-Message-State: AB4q+uEPBi7yJegKa2WQ0Bd/WjCVXgGvtoJekh/f8Tnbtb7zd/kfvON6
	8CFaIUwP6vStM992tmUIsyho4PGhnrHYNhueBRRg913QfNtKyZ8oRbi8FHKKEazSY9KhUI8XgYp
	dppBnx0keRhdncK4KMkw+nWp43QCFQ/F7mbKg/Ia4Dvx0JL04hW7A8ZGLFCkQy8dIsQs8
X-Gm-Gg: AZFdTZc1T1hw1MaUhpSu9ndrIv4cUY+w5GX4IYIHno2DBgvRTuzwXfCbA1Q6R3byTWf
	+Sm3MBi0MfSMlH9vdwOaGHN+nRvMSt/wDNWwDaFxUq1OLq0XMCDZ9m5CETpIoyj3GUtJF4rEzSV
	tRdTU28t2nUp9U7nJdHKDTkMUigA9MDeZE0V7kmbvjsNrsCb5jEvlxHBFbqt+k81YzR6n7IR1A2
	v1FL3rHLTqayKrnk9d3K/tx8puaoE8HajvORo+9sMXMInUzv4m9UK72VMapekiKaPSxRFcYi2qs
	ncDmBAqPVyCFKO+TQNdQbFuFnWr6XYgy7Z0fFpjS2wGQ/2xUDVPTgwGNIFqco8RDw/Fgk15t/4I
	PcJE6/w94B0U47R7bT+pzB6g0o7/DZT1yejjLkY4cZLN8bTbJemNSQ3Ruc0Nl2v6eCCcnwxCrNI
	Q/D2rRQ3aoZtLz2Kl29KE8FEdqRtINltwF/u8A
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420795ad.55.1796983681959;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420555ad.55.1796983681479;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Received: from [10.133.33.51] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm13746505ad.70.2026.12.11.02.07.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Message-ID: <b9ce6f49-02f4-4f45-978b-bd2a28ec4b4e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:07:55 +0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
To: Til Kaiser <mail@tk154.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Lei Wei <quic_leiwei@quicinc.com>,
        Suruchi Agarwal <quic_suruchia@quicinc.com>,
        Pavithra R <quic_pavir@quicinc.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-2-mail@tk154.de>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: a-L5HbtCy7-M3X8w3znpcrpYYcCmlSqq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX7zCWYz8JWPYS
 37iHzfTM7MqBwoeOb52JEWT2W9+3ehWhtEYJwfYJ5qEO38jgnNBLqntIinX5fqVoWqbY4O9hNl7
 R2Lp6kJtw0ZPrDnIOm17m+eM8q7VEDOohQzB5h48i9C+pSJvJ7EKIYk90pmo2wevrtxO3ICVcpd
 YW8kLeBRRXP2veWwasD+eyBgVjJNq4h2ROP/mnVTM9DtZoTgggls448iL4t3l4AwrV2N1p6rR+t
 OUC93gI5yUxpXN4YE/DPgcWh3yCED90dILdgsRxttUf1MHLkcIpw0X3oJhTlXrYwKbdjp+40hUf
 3qbVirWN6lS0aehTk23ViPGo7eS4VZgWdwXcJcV3CY2YA22ZNyk+LjYCrMHbr1SOkk2WdTQn7T+
 auZXpTqCG8eqD25iFIXby/RcHTk86zgFjpSW7R5P4uChrxAkUJKCt9ITOII3c0WjTK0zgEUL6Yl
 37KnVyLiK83Ip2Qm/7g==
X-Proofpoint-GUID: a-L5HbtCy7-M3X8w3znpcrpYYcCmlSqq
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bcb82 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=nSWylTmFGROYY2x7j-oA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXzicItUTCto5e
 ajM7NqpKJ22x1GriFImC9nURb6ObdLBKR8a/cLRC6i+hIRevsminXNnRc0X6IWa7KncCNZnAdFq
 mWoQGOBUenS9r3YCShqHt4KxcrxD2G4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040



On 12/11/2026 3:38 AM, Til Kaiser wrote:
> IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
> panel ports instead of six and four interconnect paths instead of seven.
> 
> Add the qcom,ipq5332-ppe compatible and constrain the interconnects
> and port nodes per SoC. Apply the port-count limit to both container
> and port naming forms.
> 
> IPQ5332 also needs the GCC IM sleep clock. Keep the shared EDMA sys
> and apb resets, and constrain the PPE clock counts per SoC.
> 
> IPQ5332 EDMA has 24 TX/completion rings, 16 RX descriptor rings and eight
> RX fill rings, so the full EDMA interrupt set comprises 49 interrupts.
> Constrain the interrupt counts and ring names per SoC as well.
> 
> Signed-off-by: Til Kaiser <mail@tk154.de>
> ---
> Changes since v2:
> - Dropped Krzysztof Kozlowski's Reviewed-by: the reviewed binding used
>   positional EDMA resets. This version uses the named sys and apb resets
>   already in net-next.
> 
>   .../bindings/net/qcom,ipq9574-ppe.yaml        | 91 +++++++++++++++++--
>  1 file changed, 83 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892..f3708a33ce47 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> @@ -74,6 +74,10 @@ description: |
>      +------->|             QCA8075 PHY             | | PHY4  | | PHY5  |
>       (clock) +-------------------------------------+ +-------+ +-------+
>  
> +  IPQ5332 uses the same PPE architecture with two front panel ports and two
> +  UNIPHY (PCS) instances. Its Ethernet datapath has a CPU port (port0) and
> +  two GMAC/XGMAC ports (port1 and port2).
> +
>    The IPQ5424 PPE reuses the same switch core, but wires up only 3
>    front panel ports (GMAC0-2) and the single EDMA FIFO interface; it
>    has no EIP FIFO and no ports 4-6.
> @@ -81,6 +85,7 @@ description: |
>  properties:
>    compatible:
>      enum:
> +      - qcom,ipq5332-ppe
>        - qcom,ipq5424-ppe
>        - qcom,ipq9574-ppe
>  
> @@ -88,18 +93,22 @@ properties:
>      maxItems: 1
>  
>    clocks:
> +    minItems: 4
>      items:
>        - description: PPE core clock
>        - description: PPE APB (Advanced Peripheral Bus) clock
>        - description: PPE IPE (Ingress Process Engine) clock
>        - description: PPE BM, QM and scheduler clock
> +      - description: PPE sleep clock from GCC
>  

The GCC IM sleep clock is not for PPE, so it should not be listed in
the PPE clocks, please remove it.

>    clock-names:
> +    minItems: 4
>      items:
>        - const: ppe
>        - const: apb
>        - const: ipe
>        - const: btq
> +      - const: sleep

Same here.
