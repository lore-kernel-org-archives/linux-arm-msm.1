Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032135;
	b=H1UMKQH9JH3Wu7GZYcY1yIr5HxQ8Bi3gcK/l47ykG9mQB3GOzx+jSC8fsjHKRjL5RCJu
	 jQhCiHWoKVEstNe5OXuIjYZm105NJcJXa0UAzl1LyZT8zi5AdYQ6qkB68bqzt/LbKzNaZ
	 eV3nPDZQveRlC6HbsBnjOy7qZcJELakfLasKAafLH5ykPXXNgAIi1nKhF6UMAtNBNK1nM
	 yqYpppaYre89cY/tWaTgI8//aC3NTYQ32GxLd/MLEzArlNY9RNL2evBAz5g6L1Kp0Yqoo
	 Jya8isFEwRwLrCoGmfz6ZIpWMifxIU/YQORJBO+fU/CpNYQdGJzTxJ0+VPxi0PeLyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
	b=SxGboo8Kwd+F5rwt3gncc2mmXuhaQBCkNNxNDQ+mkg+808i7yoWeVw3ien0yYd8XIhRa
	 mcGJhNX8FNBXlBh0TsTLid3L2necGVTMIvb10sduX8/Bl2j7DqmMp82INsbQlfJY6vlVv
	 WsFrCknCHI/M37qjEAsN3jYPKdqq0QkAe1+aiKHzplcPcqJ1b3XVyMTjne7lMSn1oEqIZ
	 a4IN8o1szORX+RAq0zX3lIhnWAIufKqZ6oi75l7C07oKFXQF5EbbvAMHbpHWiLZ+ORe4k
	 dmjKiLf1wMgXTCPtFFAdBZJt+dIYvP6mXUtwUFGbW34Bic2cQBF5BkW6I8y2MuKziFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602D1606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602D1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAeZ3018185
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=eBdzt7s4RVTwFTKl
	M6BFTpvpQltbDkGm6nTXYq/c30socBoEIMQInJtYiRhoIggHEsnLvb92vPHwoMEd
	jKCVGchg9ogJs4IKlxBcBLtqVlhcjy6vnT2zUGwqvSFRuWc3zuv1URHSMDF5YPeo
	k7ILuwA94em3FGytueaTmcd7Ov6RoJY+6bD+w0ZY+1BKrbAI6OOAeECf2tTFSDoR
	TbIs/4EJo21fxTa3KZB9mFivILLykFVnDNHyiFFKPT77t/1zeZtSskw9FJjyiHhi
	u9G6nFMV96P7xk3XVrphNiJEGTxX72uKrxvDuTpSvd5FTBbvHGDCZLqq/ToLM9T/
	J43xAg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1kd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92108bbec59so12088446d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032133; x=1796636933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=MWx2aO0HBUfIVOEE0Kw1mn5QZ+VOFGhZ8AWdsRbVO3Gizhuk/tStfUh103e2Ano9kV
         OGfkS0Fz5f69ePUPESoCusbS65tJ9Aeiyvzzu05z+0mGnoHdwgRs0sjZ45ZSc2rN8KNs
         p13kc0fZNnboIjQ4KujPQA/bWdLyXs5Ey1nR29Rn80sZikZFwGxYKI0k9w0w09f6aZkA
         DV3D+zV7VkD8RH9s79X2NuIqrOG6V/oxjr7EWRyatJjt3hpXgAc9kpR/cpp4kL3L6wcp
         wyOK61X9QY0DjuYCpF9GcHtsJQgE07i4VvwCodvyVK12NymNN7kiwu5bkQoAUUPi+giN
         t5oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032133; x=1796636933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=h9krhL89q+OGjm46/+Q5YlE7gQXjCHEQwmt3pqQvnKoRNSwxY7lrY6jzXT4yefM06H
         TF1W69H/7RN6tY3XFvZ/mwp3/Yt45hXC8IDcN8Up57Pnv3nks7p/nXXrdDyRwVOHMWqH
         rfSwuq9o8yjIe/TmNF8hr3L8U9DulkBVv+f325Sn1kJ06Ja5eCTGsHcNuYCmrtCqREZK
         WB5+/3cCr3Vl4lPj7PF74yReI1GAGt0hhCZ6L5fiT3r01k9LN3EClb8MRzGf22YKicwQ
         XSoxVUf9tpfBedCGSzLgru2FdbZ0vMh0Xa1YdYw0rDtCLe6d8jlc0xqDbcAR8e2EIe7O
         BOWA==
X-Forwarded-Encrypted: i=1; AL+hErGzzFLZfoXWr+WBu4tFBaOJRm4LfrRgkg1czHyKtC+DXCG4uyq+HJ/+KgRARpsAxISFhqsY7H9RP9KAJhGV@vger.kernel.org
X-Gm-Message-State: APuU4Z9Swm64eUbDzPhF3iHpScZMro7DjUqQZd7cWbUks/c6odJDzA13
	qJ653FVNB1v/1DRAnvOVV1a6hJENSiInm7McjeU33I8DkHcHqD3JdkbE6l3oUrwi7ZvUXjBh+pz
	1z/jCbKBhfaYBW+/Q9akl0VJ0LT1rwOh6bK+6m9hE7tUxH3yHiFnVCk7+9YbnHYh9rDAg
X-Gm-Gg: AZFdTZceoa5zwS17R3UP6fHyRX3mSVcaLYFGUPEQBvXSKCjaOg3/44YfRZ6UWgwS0yZ
	Uq3avwsTNy6Af/hQ4A89HPnK3/EOeN2KASU/gBJoBKttB1Va87CJhY80Jxrify9NwEuetNcD6+e
	x6IamAMOAGCtPrT803u8BlCX6ZWk7iIPnD426zc26gfpVHlctCh6hZ7n53xJK6L36IrA4pILWTT
	fVUmHSxLB83pbpG75OPsRfVJJsaeEJb4G4DqZBfjGlTqEhfW2bGUdPNJNahUbvAlOIK9a9mjjH5
	FRAsYDNo00si+3OHDiRH8adcyoK54m5JvIUG0Nq+GNwAtMePFCRbApUitXWXnm0FhaadieNpya0
	OpU8lIUlr5AeDo0FPbVHMpKeqNkTFPO5Xxf87eASf+5Xoop5EJvciHkF9IH5iwf2A20L09qw=
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123956d6.4.1796032132743;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123576d6.4.1796032132262;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1119143466b.49.2026.11.30.01.48.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:48:51 -0800 (PST)
Message-ID: <999caa14-5fda-445a-8957-333f89985c86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:48:49 +0100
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
Subject: Re: [PATCH RESEND v4 03/20] arm64: dts: qcom: kodiak: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UYu63pAYvXpBGil-1Sic0yCa6blK3DB9
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4685 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=T-IcixKpUlyPSrJjbT0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwJirno9ZYgDw
 jqQKZFGoek5CIBvl8kxE3OHSW244SJc9a7v8cjqqQ1nlGGoHxgPztPcvSITFAbEAS/6Xkt9qGwK
 yvwY9QL8kai4jCh4wDVVYzgk67f0DGE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+ara6068fTpj
 6NFrBuV8AfYUOCbxxiDbbhUe30VQWwIVuIh4NF9+ZL4ji8bfGuX9LXgeLTCiYVnFt08Upqw3xv5
 IbMu/4ku/0wQWrmTo/E+0SzctSCvHJz26VVmD4dh/uQIMWK9bW2WJXIXaRZxZQD9Yvd20XQ1Xsd
 G7hwfQbFhAjwLqyhaF55vknolHRpGVYqgKlB7Xy7org7I7oqNw6Mq5K0VTM1AewhO3QzJ6RltPu
 nP//JhB5fTHAQvhdF0w+5pCjpp9iVm3hHMCfVUQVBkHfJhndPaiha1Pojk/4BEgw4hT67n0e1Dc
 4bB0a6YpEI/pOiDm7DONjw51YBn+9iveMoIVDNBDu0MEkHQ48LYfgGn+r0zqbZe2kYBIQ7nD0AK
 3FOGs8tqH5V/BXjZHq3ApcsSKiZDTaN0iJhTrZrDQ1R8oZFUtux/YHHBIrYWhIyNDTsl8oynG82
 C/v6SO+TIIdDk5eiJQA==
X-Proofpoint-GUID: UYu63pAYvXpBGil-1Sic0yCa6blK3DB9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
