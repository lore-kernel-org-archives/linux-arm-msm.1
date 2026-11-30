Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032280;
	b=ccdU43ZVaB27OGWmWk693cfKsrhgXLc9H9PW6yH76+uCxS3ez//ibSQMdxyIsZF1ji91
	 +MxAecxdTEpgyHMzmELEzwK0vOSTCphIagYPx8Aa0Rgyxwrd7wy7LunYAl2YXZjQf9hcD
	 gf4k6gj5MQuKi+i93LXyEENzDYGxy5ngug3eOWC2pab5/L/NK0P2Nr2ewZTosz5j6Fp1M
	 z5arsAwlcr7XNp3W93NuaPAOOX3loIdf1veCALIfTG7B/tUDSSIq5DdqEX9dYNdVbdEeS
	 3ioCqzJm2nZJ6S2ysJv5PgK8kCrn7Fde7sQugm8B+gZubtJ1qveIQwJkCAlVC7ZWonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
	b=BK4xAntoQCwcM+qwd6tlNpjQMnU6Kapw2c2pRZlNavy9oVzQeYxZZy+USbG4AUy8uozt
	 QAnR3tNGD6uf7ufab3MvEXJS/LbbQu7L3a6d0RSyAImE+umSyLbh1NDMWf5uKBBDwFTZB
	 vWngI5s1sYZ6NTbeaQW6e6pFzFsFsr7V1fZV+ZVyQVGhuBwcrH83SDKcyIJK3wEtgbjGi
	 qCq5nKhhKXo5VSrMD7DBd+TrtTo/puAyoLZjS2wX/GzqQLgsh8ZpjqBnDVrJv0jjJmrro
	 oJzIA5tQSve7UHbzTOGyvnHQTMbO/5gk5X1oMpJJjqAVdVMssgW3NBxLJ8YYJ74a8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlW5fOsh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2FA606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2FA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlW5fOsh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxGw2003998
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=; b=BYVpoAiCxnutMyHg
	WF/epduMvikTPWpzxS+oj1Lda9bulYrGoeNMtX7WRombIrdSsYAaRhCWjQNaSj0T
	NepVGmAqNlCNE5V4OdDQdH3gOaSgwd6xy4EpHfi/5cXqD0FpwN5gyMhy5jNqcKL5
	BOp1qK33XNkAKKdhlSNbu02J1xDmw6sAqslEfp4+NWSUOm9u3RrNqEg9tq7vJrE8
	cvnrVnI/ykLX1SOgihtq8F3GO76/u3f273MM0V9VmiaQ/jE5QeAPfb6ytG8wnef+
	SXdBisBTnvLqr1W80J8su8L9q4lXDLkqyHOBu/gApQ6VenOtALeqwCAqLtp+Plor
	qv6efg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so34289341cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032278; x=1796637078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=GlW5fOshj4XzbDh+rWpN7xrvjx4AZg7Q0emfzqFARYlaQYfdHAOg7nSVXk/nAGn+lR
         rlYNDeeWyWO/HHXBVoSikWqDMOCHxzr44sT8/2nxbl77ory9XFTQ2cv7t1LVHmbvT+as
         CCecoKw2U7PR5fNXkintxuB/UlesMmOGwaMJbBRxCwRCecjv53D7To5CESPoHxjqKvyf
         k0jIAJq56YwNqRPROpkTMm64TlElq4wIFjxluBRhN1biRpSz+aA48MjECzNsywpVcLj1
         HPRne7z6XHOq8+SK/92+/PoZFtbC6DfmmTxZYetE0fbqB1x2hRtWkEfZk1BLM5vz8zKx
         oaoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032278; x=1796637078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=ZVaK43sjtXEaeiXfF/eWX7IBI2fSbRw1iIYtRL4vcxyJQI2on+ATfw7SNslkMVJ7UL
         L7iAa5WO/2Pmy9NeGRlNN6K80GIdO7WElq4/u2Z9qfjQAirNcK9kLPi6D//qB/7L1q/o
         HBv4Kyi8KfZNzdUtLw9SZ9crjZmyizJIEMyhK3NzSzS/q73JOCASy5LdgTWocneRIGoG
         dQAq04OAar6/pF4bXPDl+cxi43SQUFFKBakg60xolcSBFlUV+CKHaqpj1ubxxzrGcKLs
         Ev2H2+jTOINtmQff7h80oOZJUYuNCdQ+ZwmknETw0oOZVlD/Ms+xJDcvSJCQH+CK4v3q
         0y/g==
X-Forwarded-Encrypted: i=1; AL+hErEAMDAWTKzYdaj+9fWNbQvSMOvO5kOB9mFTxvIRsVwk2w+/6Fn8XSpFOmhKRibB+7UxLInQrUMHftIpZjZm@vger.kernel.org
X-Gm-Message-State: APuU4Z9bnebtAsqLHfDM+wrIbjcy8XwaNyqIBU02VHLDlLAK9u7CjYpz
	1XV3BSrQ/Ji3JTiqPJ7XmJphtiKaQ4RhrXpPPoDwrYdwLPzI3exbe46PRr8aI+3mSPIlE3B4otc
	srFiVchF8mcr7xtmETZQJtx7eYxne2IUTZRMXthZlitxvpLtrZKxazUbOiUN0vAZSe6Ft
X-Gm-Gg: AZFdTZeVZRG4RAyTyqERj4bHRBiPuJ8KqlAdGn63GXbzv1CAF2eEmIPGQWPSuV/V4/D
	hUcG+bKAtoSSzE9ME9KIkbrso1v+K6A/b0OVUKypIe+cjb7e+g+JwSYCGw3mK8okDciS79KJ5KG
	xJvW+2/3gDRqAYscmnZIdmEABmtAjFLFOF/yMLegImz9gzug5br4Odv8ywxieNk8FVdz0WZDFnJ
	U0hbv32JErGgYOOFr+eQU146OsreaFRjo/8wigqTVsVY5bXpOHg9DI7GarpJNuUxiobzXIdPvFX
	ShqmETPmjpxIks2jEzhsw6mYJ0Fo6NS/l+oR3C+TLCxzILgOFh7K+GYqzNBvsrDPW7itoNBXZTs
	fwrpJfDaKlN6hDVKHBJXYkG2YUAW1EPe76k1/0pJaEI+73EYdBhoIxi/sWdOIwcVuzV97Pmo=
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806122385a.6.1796032277571;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806120185a.6.1796032277135;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:16 -0800 (PST)
Message-ID: <45df397d-bf52-4c2f-b3ef-74751eeb7c96@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:14 +0100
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
Subject: Re: [PATCH RESEND v4 15/20] arm64: dts: qcom: hamoa: Add GEM_NOC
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
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4vrVCWYs2Hh0ufGoyCt-FWtmc72PrmgD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXxq6RxLijRQ1e
 +t/Dc5bnBoHrtUXT0y9IVK9o24cggdr6Gulv0HnWFXFCI6BM2kGndSEFGYMABZX2b2ifm1acjTk
 jkeyV4KvDj1ZPMWKjHkZWzdntgGgRW0=
X-Proofpoint-GUID: 4vrVCWYs2Hh0ufGoyCt-FWtmc72PrmgD
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d4716 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AOp_SCdKuZT4TQ9wWcUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwaQm/WNDU2jS
 WzaQ+aTBp/paLuXTaE2Kw16Nh4nwa6SQc9U6OC3EwMIwhvz+2TTgyaE1kgp+aVaafypkpx5gSjR
 l46LGGQ4GFNW1MDDClf81jmnIumhC+L4JTYigtbMJHBYlsFA6EmdT0mMJwBJ11OBoi2zWdCwXqF
 TumArLJIRLCxO6uVEgv5xwZLQYVag1vsBa6gNs29SQcVuhtzTUQmyG/G7/zxgT0NiSVMAboWiJk
 kl88EJznZ4E0Zs48fH44Q3kfxjSyupd2P/x75UNwQ4XL0y0UqWY2OYEskZEWauO/mVEkfgNpTPz
 wwpaxlpZYfYoPbjr9+RhIur/UVv/mBz+6gchwIdT+NbbrszdHaygES2uq0Cp0dYPVuvxzFpKK+g
 uk8rWY0PgWPrL2Ng6PFJo878SFWMhMB2yuCrSNntDJk5RImoFFN8DUGVgfr6rlEf0Lw4lMAoykI
 o7MhjVKQ+yl1bpxmEoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
