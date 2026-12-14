Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251774;
	b=BSZPJfwrYze96mvZJPzpb0ByvFE/lPtJxxRZtoBXPmkfGy9BQ1I6av4o4Y59dilHiNYL
	 sL6LMfhAtoKem7tWYIrmCVwkXpWzJ4AEMtM+8Qjc95vrQlihbegWNnk/duRkXUunPhrdN
	 cK54sASw/hZeM35hZthAunk2vRNcF6/tnxAqv3TfTJpEfk5Wftu9Vb5KZDpenHpZMd/vE
	 t8UU67aH2JB3iQt9RCKD9u7bScjOl4efrFzdiOyoWB1wKHpWWInPqVzynwTBxlGzqPBqO
	 kU9ZsEh8pwFAxTCBxgpZB7xr0uRs/U3MLzvqpSeRGM75Y8TL+RcQWBpA+U3fjOCqXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
	b=U6KnHKrkO2Zfi5qdCHshFLr1fkCcIW/qqIfokvZSORBqP4/e6n5/zQP6PgKOZ2/ZWUjB
	 eXPvvsUUyFU313fRpD0RqSP4V4e+XEzGuGQNVTR6AoGatW7iSHmIoMcT+6qRylmdIot0v
	 18LK2noBb3fNlLfqPpw4NR2ytGgPYd4O02t2sKfKJNz0ZaLl6qPbPvEjaqqXyWn3Hn8SC
	 iqGfsB0b2fMEY8ZU2bXc13Jg1f7fyefEZzzrM24gTfGWWkQP5Z7xFq7/FrZls1EQ8xPz8
	 H3gkdVFZaL4XfHm4M+0zzaWMkZSOLPZRYyF5EylEMAYj56Vtqz9cqJSH41nTsHvIHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF65606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF65606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIXt1197314
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BaCx8gYtL/eynF0y/f1eVfxS
	ubj9pVBKQUTsztNnE5g=; b=FWxqbO7lrndOQJFSIbuXhlZlpwvjwTKz+iGoaR1E
	OG3gAWWmXpuGY8X5nZL8pYe7FZRARwKOpcwYyyFs89prCPM7KMMDvi/mbgDdmNaS
	r0C3P7zu0D0U6XYyu957LZ14E29Rl1SHgTpaddDzpXLZ2FzbZn8LchT25X66loZu
	lydTGv+Ex8bXi8gsOV4aCPuxgMdfJP8z3gUOPEIzQuVr/bkEXTXjhRpsDoiPOTUp
	ThLasO/0+zDSN/FZMXjIr/dxvSSl65eYtnHf8xJ4Nu6Zaxgv+SlOew20yBaE5F1i
	yFLpU86ZtNA5b4UXZ7/hjFcj9KKafhZerQVbQ0rmFeZSeQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8a5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so1884570241.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251772; x=1797856572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=iGfdRZflkI0e2JRDNWTEGYRinf7I/PmHRJ2DeFkIjY1G7dkLOdzU3lg9o53ILEfi4O
         WTXrDH7j+rQIiHKsQD5MfStmVmrDE/0AOBvHWtQ9XHIebNEm5/Jq+hGTUCkYhV1osroO
         j0uEZlGVos5hoUIZEDgt8s5+EpuKtlE1bfIIHA6Ppmhkwneze8dZc4fJ1V5aruzzUc0n
         sVNTAg0sHk1ZvnNuv/dMMVcokjz34A4eECRnrGh0pL/3xN63IRnxK1svjT6/0Pt+ARFI
         kXNe9Ls7IWOZvM+StbDp8hu+xtBMANosOvUFvIhfEDY4ZuwHuqkHsBBIuY0NlMlmkWqn
         VFNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251772; x=1797856572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=jdoeiNINGMkYIGo7z2SDH7PUBZ+aDAPAAEMTRofoWnXfCdS/Z2XPp/JiLHGieCnn47
         /mZp6+iuba2RCQbD59OLyUHW0wFRn5cYm0SxtxF7AYN91I1cyEeOkOYjKUME3fTi4l5b
         D7xSD4h97rI2Kdjxc8+OmonNYxB9cgpBBEGz86IwwDEd6KwNU3BKd6PC59ORNo0RocVm
         TlGvXKZOVKhUokLTRyVCLpKNfdovg1Q0/Ks8pPRAC+c3b47vMbcKxV5nHQNrQvsH9mFo
         QdMy8cvO5Eb5eK/tpmS7uDQ0nlU+xSnWqvOmI92JWQylQEV4tT4DtG/Ly3kcYGofZZvK
         Tbvw==
X-Forwarded-Encrypted: i=1; AL+hErHYVQcWflrYjegY8m2Dgz5IXuHRXKDsD7xwnfjDs+zwCUczSB8T+KXPBUr0rsXr+6528VHACu79L4PbzKEH@vger.kernel.org
X-Gm-Message-State: AB4q+uFHb4ejK4jnMVAb7p3AlIzYgDSlczICnaNl2De/tKpsWvPrsDvA
	TBlsh/YZd1+aKXak6FSi4JxYip+tWlMHmynkTYn1p7X8JGcY8JF3ESeDdOhCNRjiiLWK4vtMegC
	eu/bC9lNi7eJdQ7s4UJGXbKJHjmnS8HLVeFq938+lx7+PZWVcPi0ykU3yeATA+/bcRSOfB8ZFrQ
	2U
X-Gm-Gg: AZFdTZc7efrH60rZuEaklHN0BxSDQz8yt1CrFLxpNLOb9lPg/HbK8m+cfIS03J4qyit
	5lS2TSUJ+oOMQW7ttdKhkjbvQCx7nWMIj3P596CjVDhoHeoTqhvrkKBXCgu2HQjb0D79BB7k3q9
	EhBc1TnT30Zbddm1tbPZOlKzkGtn/MrX172DH88yiy9I5GPbi2RbQ3KxZtOpUHZkJ2DvMCRn5iP
	tQTTa4/EW4VB+EVgYkDaYhODQEFE5lKaGArywRl4MSWCcM3PVwO+NuqrLaic1Gd6cRbIO9UKz2W
	hM6FOPDOwAFgBEHHdJuNcHbNaeca2MtWk+ZPgJZsDWveZfCBjylFCKb9UNMjlOMJsY+dQAt2p2O
	+w1rdu8oErJ6NhmswQCBY2WqauQlkhtBs/h+96WzuBQ4TshQqpzZbsOZsCFb7bnZStqDU5J0A
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986384137.31.1797251772258;
        Mon, 14 Dec 2026 04:36:12 -0800 (PST)
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986370137.31.1797251771607;
        Mon, 14 Dec 2026 04:36:11 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm10763457f8f.8.2026.12.14.04.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <y4uaeaqmkue6omhhayqnfesdfuo6csvj77g2y6kdwhgwd4v3rk@ytctvctesxbj>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/UDDqc1pGv4w
 TMtLbt9pJgPhlk3hU2+qT4fAne9VPR5SGWmT1mMRzwzAQVHo1D841re9bkj616G+z+UuJbIdFv/
 /HnEL0NLyd0PxAajrR63xFHcEmgbFom79AtJ7K/CHWW35OCnI9h6pBnwInSVvLPxoUmZ0bXcrmK
 T6xqrUXBV/EYfXtJrqxiO03sHuntInAbVYjXSJmP+ObrCcUTjMp8+LO2gLQPk/O02DsykkXL4td
 9pD03FLByuVPDknYLVExiWy+1J+olVzoYC5QHDXCXYa/URkbHQ5Cv2+La225GsNR4xpb+fR0D2a
 qAgRf1St5gNt1gv0/hHPCvmR4zFDn0939wP45IoRKjNd9WBGczfwC9oHSEdWHN8HriNSR5U6Zqq
 hMzrXrzIh3Aw6c6ufu2eVGM0L2fD+eCvWbPT2WPHPV6RFb0dHVvkr1uFll3KPoSsjN5/cmTZqjt
 BqaCtU3aZDyobANmK2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXz0yBK55UoNPa
 1oSKRQfP1hSnQIpkZ4nBkAC0fbbdI+uDd+sWmTH1Izpf4TxEnq4vBSiCUq03ZGdj1371RwghTcT
 hUmnHzPXKMQcuo+Jw+HEecEuI2uYaE4=
X-Proofpoint-ORIG-GUID: 4fnQM0m3zW_rsGTFpB3f1zu7eyRjtzM6
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe2bd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 4fnQM0m3zW_rsGTFpB3f1zu7eyRjtzM6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:31, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
