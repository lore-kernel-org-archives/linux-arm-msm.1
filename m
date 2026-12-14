Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251892;
	b=BrwY4Yx/SLOO0OVcijJt7mnrSlcaINAs+RIZHDKELM2B1lG4F2WVU4/WpqLeAYuqmPOK
	 IsZTmIZQPQDBB+h975v1pgfiMJVLaLn9DXp1ylkmcyT3LRruPHzbKBfo4n+Y+I+rLFlp+
	 BfF+RKrIrJaXbAvwYNVI6zK/dhPRua2atdmgq52fcuDnNOjE/ZXyzdlAWDxECmWQHjSi1
	 9uro8phJ763GQ2x/ANAzrOvhislzwGTDTc2A3YKrvUC/AZ8ipi2GoXb7GF2uPq8Gjtd6G
	 2OHP+hjJhTvwnl7kPJevhM+neTGQ0VWcdY5Kfut/SDKDYdz8fQHiMz7tKbukqB0stjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
	b=4FymVCN3EDaOn6CyoEnopuNM7t2Bd7LwF6Z0dTT7VsaDLWTeawNXufT5hLhfHlb6shQq
	 YDn6AnyZK957kLkvPOeG2RMR/1CH4pJgiYNa/kMvPhFnt0qz/GzfY23hcvgTJUpkmlP9q
	 CQ1w/gLo382YNLx45MpChdEXLC3QjLOZv3V47TjbWDNOsSF6FeY74zTRGSJZgbprcd3jz
	 EExyQTxYAnnWwWcwgYab8bObC4HTgGho846zITpBhjew7GBRfOYDRGXhLGmBTuFyK2ssr
	 K+g+JmhmPMP195ulEvmB8USSTv/O5lFGn0WfP9RsVelAZ1hkSqVU3L5DX3/B4VXexwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06973606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06973606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXDR802844
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UVDyiaPxuFI1bE76SPFvRHEB
	mQVYRutIsOI1ltgLb0U=; b=HeupX7GE081BpmubJRvM0lIEjEU4yxkTIdSsTK0O
	VewMt35ubBOvxXQueR41dNwSrVGKcKmpkH19W5GLjo3SgbVkdvyFrboi6nrA6Yug
	YLLQoYxP9KUB4AkzgmLiEOskSWW3UcV2rn6UfmhhcbAbs/h2nU9dugHnUYxPN73M
	NpfjR4yyDag9UuE5XdnCRKKiceMjvZ5GD6tLdleHQpuScXYvMB33mX+bSJG+S2iR
	4bZESPzMZX/EO6kG8+x5+Dso3D5JLpLqCpKyIRRzDOw+kutdGphIU3QXwzm4FeIQ
	Xd+mdqpjm6TThRl5JCX5aGqfbYLSI1dBHSQLVzfr0IkOeA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgvpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so80288361cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251890; x=1797856690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=HdbV8OLr9+bW4CQmkzCLFTesj9mkSWe6zMqhYHG4I1Byfq6zABLhKKy19nSfEq0YWI
         YOT3dLmgwslwIJaQYGaoaU+eiuLRYleU8Dpv4CghBC7y44AYbnO6bloQTZ3e+iHS5ve4
         sBLJnS/h7fjXc+aWsJgSS0lPNhZacN9iLL7u8jMlLSD3ddiC/cZI7rZWIbvL567ce3RF
         EJLjHpxsPJ788qynrurHW7Kka1Dz5dDwYUBbplYIC+JODkmDkIpxIpRUEDQNtw0Y1Uq7
         jJ70FGNmQ//X7ek4TZI89G7nliI59BZfC0rfp4kOiyO7kC+CMJN9MoVENlC7tiYG3u3q
         nwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251890; x=1797856690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=ra7W4ZHgzUimNdDri8TV4ohh7l5nAoEQEsziGkqQuuQYQB7yYDllYdg2YwgT1S2jLq
         kP3qYlPH0L0Y5RGQ+MvzpeuJ4vnJZJWZm3jtu1E7BrUUjv7JC2K7V+/KYyFdTQg4GW94
         gEgCUkt2vfMjooFAgLzVxUzlFwyiZmddidoiIgKe9Gfq1LfgCgFWz/LTPAsz1wTSrsR0
         +4NFKAp7nf9rtCEDP4NaD20aCYCRjeH7x0CEFfW1GdAOSWWS9a5c1Djc55E4JOJxfPUD
         12u39w4k/jh0lVk+zF28RCeFgq/tmcub+2SkgaZP8KoSbo58vujiEF74KqA3PHmmH47e
         stXA==
X-Forwarded-Encrypted: i=1; AL+hErEpQnwGFqf9+b8YqHZm4CaqyQfwAIlkAVD0ohhbn22J1iFdLs7WegUp11kU0xcQfkNmXELrob610Ash8SjC@vger.kernel.org
X-Gm-Message-State: APuU4Z8HYcXBFgS7iAwRBkh+tpdqZK9S2+0VbhUkolfQXZQrSsk0pA+k
	L/WHt86/VdUKGWGpgFzs8U8A1hSmJbSNM2jHXvbxBEpAWrSsNacG2WbPA5AkbZrWvFxtH3lFcX5
	qQXhWpDW3WnDOrsCXCtZ1xkGgQYsOa7wS2XasAuhY0QFZpUzDVmQHyWBtHZl4yN5ngXnm
X-Gm-Gg: AZFdTZc9LSFp9EEfLSgjd5wrNYuuzvlHLU5L0sVotN3DURWrvvZDULQ6RscpX8d0SWs
	OV/1Ud8V3ilBVmZc8ncDb3RS8k9b+SfmgmnqQOQL/zLp0JtT0BCpTfugJL9HvYjn3Fu7Cac9Qfu
	y0GpcqfQaKdOMXR3mXrcEvFOmtSH9FQtdiTIt3UAUQprM+iSrQP9d5/BQc/SQDjsjbtkYsED76/
	Nniit3YBcuZujCbmWFcFkLXC0riGwH0Ha7QLviZ0UVN1CcWavxL41bl+7+HQFZVMFXxj4s9fCaR
	q7JYeASUXg10ji7etalw2ttCe0CmPlsG4m78zlRG44U9wLZy3623V3xWrX88J4hkd3CBwnEpQmC
	3AY+pK3nDZNCPjIPBmsq7k2Cb5haWlufUAbbC3BjDP3ICBMuwzja0jhZVJJj85uiQ1Uhs0D5e
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033731cf.18.1797251890129;
        Mon, 14 Dec 2026 04:38:10 -0800 (PST)
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033071cf.18.1797251889452;
        Mon, 14 Dec 2026 04:38:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8000526bsm102961975e9.5.2026.12.14.04.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:07 +0200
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
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3gvkzgzwanonh5yynrfrpzk5wpxgtgh53p3m6gbundh7sy2aqg@ttq5gismzkby>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+LHivcNmYund
 MCF00uty5Q+aReC0B34pm+3gt2KGLT8jy9Gt8bgMobTyxNQI5oUjIVaKsZmMfbqyM5UZEHqtNoe
 utnyVIIwiwOIOPykFb9lpRh/MSQVAPSY5JfyDxgB5/5Wbk+zuRaIiQw25slQjuAAHcoCe72N4Xc
 8S8VuBGP9i/kmWNJk5h35v1GxoEgMFYFJeZBigHb3RxQV6VQ0SixozZHzobvqMfU0Ib/2rxoOMy
 X+g9wzgp6jqwOiEyivhNIGxkh2FeeF1XuPcyLJzyV7ouu8oA/Bs1Vm2NcgfJIj0Km/NWD+/Rbu7
 HQ408aWSQN18eUnCTnU3MtZ1Qt4zOfigvsEP38oHaI/XYEgl62O12DHX+Ai8oo+9chzkWfIq+XQ
 me6+LvkR61Xl7JHIYMW38jxFzW7KVDz2+tvoqAd167ac/3ksMl1B1fGaa/5Lrlk09R6YnmnU6Bw
 91+jiKglGz4Kp2FYR6w==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe332 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: ebkMUYFvlWbusT_cDpxoNq5y0GW3ROY8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8kT7IQ95C9ab
 mEkIsO2dilLnzX3CCDhFk0YNcKr/VYq7OQW9FEzb8FsMcmuE6zdmoBp9qw0MI/eTSoemoev373X
 EOkmf0Ci+mSdj1lPRtVhVR8IMylzfd8=
X-Proofpoint-GUID: ebkMUYFvlWbusT_cDpxoNq5y0GW3ROY8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:38, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
