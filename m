Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870870;
	b=UOtRDvXuSkH5z0NYOsF6mu3MXJZ34S6zPsSNmDpTdwvHAPnVz5xGYGydd8U2B/N8gxme
	 YRN2L4ZGW8hZhINX/HBJtdoc2ADSLom0NwWQ8hRneKIfgrFyx9G/5RoxA27KLrlbhYul4
	 fW1MIPkQwE/9qF4fXxJgY5S211S4p+vJaHB7xDzmivkMSqmtwCNUOvnTQ1Wfo5HtZWt3B
	 DabvwUNE1wRBPZzDCQNJJMahGV42PPVLXYYp+SbCPYU6YM49fq4zdPLXHLKUMZUJrrbC7
	 3OclyjFH5k+gJ2X5YjcOC2Zl5Pi2mVZnKoky4CZHDsoXcgYKg/WqZFgpZNyQUuO7PWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
	b=zaAALbpU3OQgTFxd3FSR7E1J0hG7iPzjjCKfntlLW/nggTliSAdaP8aPyQhvi2RE6y16
	 zLunagNeoUXnHkFTO7JWh+5mDT6SGGp1LZlqkMnFfp+p4nj136GELGnHgPObFlGlDEH6e
	 Nb+XdlvgYN9zJrnbmJAvGgCzJ4xrJOBIrTJ+q7g9zQI4GMdzLnPiCqol/mHMIiMTvilKn
	 Di8OOLg5XC1zem0Z1Qg2iBe6lcmXzYiz5Xjbw6stdieZRfnUjnXVZMx5j68RQOStQdZUZ
	 61Pvzo0qyymf1GthHdJO2hV/+Ke4/qBE7PIWyifDqfZTtxmD2Ozy286QnRvDblBxSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye15i6Tt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE1FUSpv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9110606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9110606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye15i6Tt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE1FUSpv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JYPbM1658512
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:47:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=; b=Ye15i6TtSmQJf9YT
	AZiTezilzspUn/NQTPyrt7DLGidocCHzm0WxOSqxB2HOapwzm7oGpFK4NsQPPmmO
	MMDn3297nOfqy0Rv5AD30XxoeNn5QT8nrEUP0NFRarP4i9MBQZoFKKpcXuZvgb2R
	pnRe6cipuXU7F54Nhi/oa9+eNn33aT9Y1qcAnBXeTuxGhLfqTtXK092QN1Z/ee0Y
	V8mVzaXx/l70OGD7Odgm4Tm29OJMHm6YUQyWsVGtMImryboyEPcc3ZzAvVLEEn6U
	VXjyzZG/G+G85LJj+I3ZwHdyE/aZSpZPLf6H3krt0d0AvCA9jrgFfke8GbW+fRaI
	EaoEpg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvaupp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:47:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1370000a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796870861; x=1797475661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=fE1FUSpv0UOjJERmnoYTE8bDc3DQIaoIKfSKRNo0k1uGw7tolM3OO38WPmrtIvQejR
         fLkG7dobQl9KIvcCOFszrHSeH5nd5uU1QawEkMhFa555l37+bNgFxvtR+3JXqaxoj89z
         L1ipdiPBH8Uf9MubN/h5yTxEhiXo/ajfh87Nk/U7HjIisGxe6wGDJYrKMi4VEK7yj4g6
         Vbdhh5OpAI3NP3SFIl5BihBxIHPKpY1Gzy2Sn5g1uQ0iMtdZoTDgyLwGf8C9BZ4Y1qm3
         kmnBFPv2aaivLISC1ti9wHrsBzwopHHti94+QQwN9i1EDP182OAUPmx+tn/CpleuKMLV
         ciJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870861; x=1797475661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=ne8Yecj3fYcRIQUrPlNYwrUJdVZaeK7LJIvIF48p7ABsRbTgC8AEJpcQb99oGN4lIM
         2tH1LJqzjdjwxe60vcEZkrU46w/Exegin+3efM9qdkSOMZfvpvzLjK8/hltVM+iAB32H
         KhbMaIBjz+nYJ1qEtyDFOFuPoQPTZo/8QAmSD5hjRPjjye6N2Q1bow5s4mIzq8879+pP
         ZVf6o6tnj19vMZhuEI3XjjSs3g53U6nqgygVOVICx79N8q3aEgo0RfJllRU3bA4qf6eG
         qBaDCmfe4vun5rfTNEPtaZAHL3ur42hAaHp/tqmG1Z2LKXrnjZ8MwUgU34fEOHJkY+qV
         klXg==
X-Forwarded-Encrypted: i=1; AL+hErFFWNrqUroXXO7Qtg0gw2SUXNl8xbBxqE3JsJ5Vk7zIijsuXgXmSqLSHACAOwTkCuajSRHlPyrQy718qFKO@vger.kernel.org
X-Gm-Message-State: AB4q+uF5zR3NEZjJ9HETLAQGHtUVChTTnepFfl1fCkUssGO8dQdvUD9t
	kTe444B7Wzx1kLXTQV2DJuhqcoqW25Y4oVSJb1V44H17xEVlYEaB7E/pb6QS8TumfkYpsf23Jn2
	TJ6XIhEstwbklUO39R0hlm7wudldEzvHfXZ4DKf/cp0wJ15zD16++H5Xpndx9I2KgaArEwfGUBY
	u/
X-Gm-Gg: AZFdTZd0JJc8uVFCpmgKjPNx/1+cUYGz0dR6bZOisNAhAi3b+UtZ0BaB0VlRdIsPtOw
	WsYEqwtdGUt1Ay4kqo9cwsrYeU13Cr4F0J6zm9GfMWWeaG1WjDVusLAmjXAoifoqA1THUwyAjBx
	M2sTmwhSLpT2RhmhnZmNzlp3KDMgob7csvm2t4Nz4ax0kzz9v9OLlwWCpIGcMI1k1U+OHA0GuaI
	vKmFwG5BffkGz+5NDpq3v3wf5iwiC4zi9G3uJb1dT+KwxABf4bvZHGYi2z2wNAXb86cUlSR3ukV
	EuhRrKow3gfam0n1uT4QTZg2cFCe17l4DD0qOcZkKy9HpqCKUu/nZy7Zgtr+bgXqXIjXLztORJE
	9GZzLBxSld79NaR55yDJgzBHAP6Rg6duqUiJNWGePN8FUTnWf5QjUDW0CIa4WY3W0ZAYVmqFUxV
	ttBCtLY/vPtnqeCGRdO+PkAlr60tjpAEc1f9t3DA==
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816922a91.33.1796870861337;
        Wed, 09 Dec 2026 18:47:41 -0800 (PST)
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816907a91.33.1796870860842;
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Received: from [10.133.33.123] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f908e7asm574903a91.2.2026.12.09.18.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Message-ID: <b4e5bee0-ce6d-4e2e-a8d4-17e566e204bc@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:47:34 +0800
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
Subject: Re: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX+lwAjZiRfSQg
 pXJYb53pNLEXuZN5mxNBW1w6kM/LFLFP+55auWRI/EZaGqlYqv16EN1YwpBxFXvuANL9yIcJFnt
 MC8yFkwxqTtjC0kwn/euWHcXuCnNizI=
X-Proofpoint-ORIG-GUID: Okfupnhu2giyuh1DT8o6xq6_b5yp07-H
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a12ce cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5NgF99BxXbuS0FIPFQgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: Okfupnhu2giyuh1DT8o6xq6_b5yp07-H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX9NYDRGiEhcsy
 L5wKOUd7xOJXZzv3OnlgJWNgtiiwdkDkspU8r6gThnyfc11ZCy36Umt2G/P2KCEdWId3pEmRPS6
 wTbkd7pFXizqSUV3C51y6Nqr1WN7uno60xeKUN+2LuOiFiWXSKHvIppSzBWF7tEVMbqaFVrSlcL
 6pztlpLeNR2VZgSCqRH3K8G4s52pL7+ItwxjSz/YS66IcYf/HHfJ/Z3gyUkbVp1hhCkXYbVxGGO
 R25glCd/nSzf71GQcpsbXQRLFqASMGghJvBdOkRjjmeMBv+L2kNSytI+Nb9FY4iT/glvHBezH/0
 eo9mrgydoYItItrKb6stJRkm5B+GMHA+BZO8AklBfqfd5jHfI+wRlRVyPH4N1hy5ZJhgARZWPP2
 nF0haNKnOUVNHbymw3LSOfdwUbxFoNDxgUR8zDwmfSXc4TTN0ViAiHGm2lnHyZ8Kovj9NzxGhaP
 LgTF8FCcwERV+C4orgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100010



On 12/9/2026 9:44 AM, Jie Gan wrote:
> Add DT nodes to enable
> ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
> devices on QCOM Eliza Soc.
> 
> dt-binding dependency for fixing the probe issue of the TraceNoC device.
> https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

The dependent dt-binding patch already applied on linux-next git.

Thanks,
Jie

> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
> Changes in v3:
> - Collect tags from Rob and Abel.
> - Correct the placement order of the tpdm-modem-1 device.
> - Link to v2: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com
> 
> Changes in v2:
> - add qcom,cmb-element-bits property for modem static tpdm devices
> - drop port2 of the wpss_replicator device as the dt-binding only allows
>    port0 and port1.
> - Link to v1: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v1-0-e1679ce78547@oss.qualcomm.com
> 
> ---
> Jie Gan (2):
>        dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
>        arm64: dts: qcom: eliza: Add CoreSight debug nodes
> 
>   .../bindings/arm/qcom,coresight-ctcu.yaml          |    1 +
>   arch/arm64/boot/dts/qcom/eliza.dtsi                | 2137 ++++++++++++++++++++
>   2 files changed, 2138 insertions(+)
> ---
> base-commit: 2c0da72bad5631bda9c70dcfbe3497a0ebd9f936
> change-id: 20260902-add-coresight-nodes-for-eliza-44a20d730a78
> prerequisite-change-id: 20261118-fix-tracenoc-probe-bf8025cad2ca:v1
> prerequisite-patch-id: 1a8b6c3c6cbeffe85cf7e9ba18047b9e7f93a059
> prerequisite-patch-id: 3e735b506605c095cd5145cbbf6d05e52865b923
> prerequisite-patch-id: 54676cd3a27d629eae2579b3f806765d2d2f4596
> prerequisite-patch-id: 90f74c034275c8673d6c5b44692297a4899e4bfb
> 
> Best regards,

