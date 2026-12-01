Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140007;
	b=yQHe3g6LEqSrDoab6wj0+gJF08qs1Fq9iJqHUwb7XW+Pc+rHz2h3DBRyra4n64WM7QSr
	 KyFCiSSDuYqsCHzv6yXY4Z8AwpZNHQ+MG7lp2UliT9jFRe/tnsTp8NcYYVFi1lFe8ULle
	 hpY84koSyWWgH8eSGIG5UKjtMVbl6/efLant+nIL7B8h2H3/o5YB5i3hu6a8c7kDvkZMU
	 LwwNZ4ETSExah7CPmbOcakgTi+1qU4weQjuhSI/mCjNrdIZnTjILEM7juA/aUEwHDVM6n
	 djMjH/3Kq96NwlVR1ovUdbdafAPok1IedvxiUedd0De9mm5RdHZ/MCd1ewdFBTyskRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=cXpR4WGjM71WrsxrHlkOPAIdOnXGT9X/dekbyG7LWiwGI/QWAhODm5GPkcRs7xqIuzAB
	 GUfsiuIoYe+3v8SdYabLBN6iNTa4GYKWv2FVtwZ5xxefE63lo3JGu1LVMGoZvYVPFzhQ4
	 mP6uGZY743F/NWSUbI1k2V/0C8qIQktOmDLrltOK6fH88p10bsvNv5lWUgi5VtnsbH7wS
	 xirgJ4jeeYBSCSrEWibZBbkCSeMstrDxF+gKBHKIAZlA7I5NNRdM1i4CCU7HVDgEvqtWP
	 j/x6927KOdX3tQqunAbqLN2Nlhb3IjksNWlMb70tsPSNMX+bY0KMe0AOGaQIh/Zd6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD374606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD374606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6N3b9Ur
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Wtv2102161
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:46:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hnqKvYWYrCG+TYS9
	wzhaTAP6Z5tvlBFw3v95vUyHo3p0HE/JewtPGBW5t949+35qDCdKmenCJJQiI+M4
	bOxnzGMev/5XEPsk47MGBruiZGkLOP9DjDTZEaYs/bmxFfgHVubwkJr7Nvd5CVCC
	oxmubjsKg0+lVhpbHk2s/eXy/PKx57V84kIcWGsJ+vZsrU8s5jSrN0scFOG4ZS8v
	97yZqKUTa0cVbVvO/eg/V04KoXKDavdwhiDeUSTcy2iYFonJ4eO57U7C5RlHfCyu
	PbV+zAlZVmzryBssC8YXdhoZ4ehwNRedjcfFWKr7/q22QRi1mA8PNjEZVK75/gE1
	Sv3Xuw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tm1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:46:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso163485285a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140004; x=1796744804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=e6N3b9UrS2x7sEOaTAtIJ3bvaiSEYvf9dxGbmsK7irvuh0epg/EY8Zx7ttL4ioSWq+
         1MaZ+K1pJFzIamVsrziLqMboXwf/hT3h/ebvjiBLlBuyMO09pp2NujEHgGH6IdsH8y25
         UhyvMKyx1TEbEll3KEcB37ZIKQyXA1sv2lXWhApU6ZaVau7/Isz72eGHPuWtz9ACrirc
         zfyxfuL8UZ48wpb6lQkaQs88IGQkNSdr4N5qnxB73+bEAolOyih35op8s0OPqUliYQyQ
         X5GrT8KhY+EaX2CAaD0516AfIyprnXzEMvUnIFEkyC5RYMdACuFuTEZTPlQ22ZXESQFV
         Ox1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140004; x=1796744804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=EpIGBDUJlgZivA3952kvq0n87f07oFzA8OWu3CbrCb2hg1hmmPjuySDOgzd+SCLTqX
         cfsRfQIv05A717/dsbshjOyOoK17Nhxj7Zhak+4gQCeqfBxiWoN8Wfqm2SbWPdX4eviX
         VdsaDkjAHflYOAgTLPr/Lsudzd/zebef+vSniM8F6o2PstJNRXqQ/TGj57qvE12i9n6l
         VoXaVJjRsAMSXUcD87jiIQEeZ0rA0V6/TQt/KafWKUmd0DU1y4nAI28tT86AimfccE8m
         IeCROW+xLfMInCoYx0lAdd8ltVQYTZ7wjGD4KxVAbfKL1s+Ex5wdGjChBQQXHTu2OwMu
         M8EQ==
X-Forwarded-Encrypted: i=1; AL+hErG6YL7DWbno+3IkLzQK+Oab0gf3ARCIi9hWfZNqDfIyF3JDuhkVhnIKmbyUwI5D9q1j3Zrc20yWLAhJMn1d@vger.kernel.org
X-Gm-Message-State: APuU4Z8NoULoHYAF/o2raH/E6zPwFviAf2dj6PybW7iKNoNkqrsHU01d
	itqVxZxgBc+EbV4TCFfq3nBjgNvkntQlxbdV3q9VPATw41k5DbI2+1PNOrdTgcen6UQP59+ZARF
	jwnz3AfspTExLyX3fz8ZwWCEVjR5BlROh2IvM3ps/C+hy2vBSHhCpPWkQHIQjbFWjuD+iZwe0z6
	kN
X-Gm-Gg: AZFdTZcnohZCI7ssxhtQ6DGu+TPbDlc6k39RtH6Qi75EUXuFOWyxH8t9s0h6huSdxs8
	xkLRUZF0DSPkHpeP+3h9K4S5bNkzuQM89bqM7DrBKkcqLzfkuMaXKSuFAjb+nOTwXPH8vZ7Bnf2
	vRrmn+JSOEe1BJDPFUSF8g2GOWKXrrlcc2GsjhwnILI2xKn6R9WGz3RTK95k0T42UYleoIY6lT9
	eW67fgPGs5XThYjOuBskplOF2IjK6h0wmqoI6QY+tmHi+4UJs8YMDRwDSDmc8wAwihbHLqc2+tw
	cV2BZ4+viwsly1dfKmgUqRO3j+0NednIZXVZPCQiIpTUGp72xe4xvSjqdt8rq9RpE+QE06KAlR+
	fLETqPZXyDNyDPisK042vTT9tDPDV5+IJ5GwD1g0wf3izRwgJ0XJ0pvjhhm0YsCxeZsE2Tg==
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238165585a.3.1796140004119;
        Tue, 01 Dec 2026 07:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238160085a.3.1796140003467;
        Tue, 01 Dec 2026 07:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm7735535a12.35.2026.12.01.07.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:46:42 -0800 (PST)
Message-ID: <68645a6b-c394-4f0a-abb1-b130ba858fe3@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:46:38 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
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
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzCx5mF4GKXny
 U1uHO3f7LBZnV9retvOIirJIeDFBg3bJ9Rj49t8a5keorDKBDOK3FdHTzqGDrK9Xbx1OQ6Vmdnk
 kKyFtGckgdbwgXqQJTdG65UscZg9lz3+VuIOTBzZFpulgBWbCVeddDo2DYAfy8dmaJCMF2ZRUcF
 1YpAW0p7AhDHeOhClaFfhhlstz+0tJi0Nd7rpMYLo9D+ObIr26oN+1YKleP8FRqAf3jnTNetf0i
 wG32FoW64LXFoTekyi6/IOhfppFrKjhVi9q5ies6gCLvdSW8ku+e1yvj8YUR6TCVOHkeyvBEVnj
 g7aGhZSzUEBPwFvswRfzDMUOhFsgALXdQHYQLwK5EL0IXhMuIWa4uDvyjNiPGg7Syax4b/TqoJw
 Yyhwb5wTRKQyNSOrXQ9QLco63LK33+XgIHEJXrNj+/LjG+YASUZX/Cfp1gOEQszq7LP9JNQS1+Q
 UbVThnYvHXZAKdwn68g==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eebe4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX9hrSIHW1JdsO
 CaI5qhLimGyr7YHFwYVZo15g73VBdbh5xGR79K/VGM8fkwlnMTVvlJ7Q9vLQVK7CpMlfjU1drAO
 KpP3EGvpHOXB+ltDCNovFEeumW1HLtM=
X-Proofpoint-GUID: yrPWSJGG_l1DSmpszUIglPPckzUdObeg
X-Proofpoint-ORIG-GUID: yrPWSJGG_l1DSmpszUIglPPckzUdObeg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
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
