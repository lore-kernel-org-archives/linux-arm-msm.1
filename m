Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005109;
	b=SZJutL5QOJmbo3Na8xMlNE9l3BRAYxHtjxZU8UM6xfa0hzIawsPqh8HQJore83eh6Icp
	 SRGN+lfNUEzhw7mw9VW2y2sMLHYFudW7ksVaKtEfkGsq7DTEwXB7qrrkhA3flOXFIS8fP
	 GnkE6g7U1HkU48L2sefR508DJuRnkU/Hpmu8cUk+NfYmPnsAkGrlFQiFfg9l1+UjEFjdE
	 jud3e80Jby1k/8ppNCBMycHqg1gGetPq536OjTsBnOhKJEYghagLwsJFNhcoILu4FwR+l
	 5MFAFo3DPJqny7R7R5vebFGHMUZVD9zwWxuQWoaaVjjcLK6EAzUpYFdl8AzRYz77w0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
	b=sr1pxauvPEA5hYMPiDH3wPbuTn9TEeWyshvUFuUb3OF1lJKE2tWxZfkKmjPV9oJy9WAa
	 m27EUUFwJ8tthEnh+671Y7u0CzQgbk75TNg8rfmrgTpWan1aLqIe8ucWg8MPzdy/tSIj0
	 OxIGTY7p2sit6W/GN+5JVd6tc2RSx6ZRDcYLP1cumBb6DTioyZX86KRSlaaHHHHPV1SpU
	 XMJ00yTIhKN6g0DY7hGDW/3fDfpKqL7+HH/QS6qWYoeCMuNdJPfcJoU1S6l4LcEiAfR0S
	 3rEWeaXNeI7RE5UrJjJd9hF1ArtuOsm+3FnKWlrZWTs6BHYPcq7pEV++FIl+NACaLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A573C606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A573C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMtH026545
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=; b=Eq51hTvZ2csAVNQx
	ot5v4MENhfgC+i5klL31Qrz2qg7soIHUVbHcgrXjMe1uuNceaZWDDXwLzd4YXrnf
	hHIznEXxeJvD252apRZr8ZKLybpE9LBycg6nrnbrnUGa2n8/auQb38N+A48ZzK05
	GZgDNoO4bhoVsGA7SrJoGTwWhl0QECaVcKTyVGBYQtnzQkSyQVy9LiS/njgvTiix
	0KMJTwfID8uTsXMGQaBwBd4wd6hpsmjWNBGuQHAq9TDKKOUkNdUlELgf6H0plJRu
	yG20FcfY+ZxmHQNPKnGPdtXWGtty4ricfRaqq5FlkETiBd6yNq8hczdOtWD4nKBB
	2ZUDnQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbbkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:05:07 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57c59d5865eso165246b6e.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797005107; x=1797609907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=ELgz4jWXZs86jZgaHzDBfqbS5GhhQF++r/jPLLRzgmp7eWbPYudenf4KPH+vJMfqRA
         Sw6eR6AqpoDjek1O1qMhreTmZORWK1mWka247hTvTvPLkrWiZiufPvw3azgRyidGWBqH
         8v70cyF0CNONkBMDjmxiqEkULN/wf2NqTa2w40Sanu1maxRLFf8eHHohbtvyGNwJ4TKS
         4mD+JAIaIAm0YafSfUBNhMBy0d2sVozJ22J+2EDB48JI9CDmGiwh1/U3itu6VH6xRZAx
         DEw1yGbdrC4FhwzQQspM5m/onwVG5O18hymS5k+3kAe+8XIo88cDz2+5cIWRfKOoMZ15
         PGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005107; x=1797609907;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=KXVgz8bHVgw5ntCmgfEFIm304DmYjRO9WvHzqwyjjYyVsz21CmpWt/fNo3ejJopyCf
         h9X/9naEFib0/qOj4YDBJIjz8otrpXkDiy4C9MJZ5wP3JgvjDiI8bDJjdD0cb1ovjWzr
         gkTsrpewZjEYQ6sVIGbQn8Zxp3Yk6pmL508pgxi9+wMVtCUb6u8Df3lW1phEExXVzac6
         NZvohDSOP53tgjFDRCKixFHzDlhNDw0aASX6bUzbQFKydulSuD67/EyNbaOqHJtyVeQr
         Zb4i7Dde+U7y7PHVtkwcpl6ao4PqDHzLLUqbWviwNjfmY+nPJ5QPyQHsnkNDRo4ZtkrR
         VcUA==
X-Forwarded-Encrypted: i=1; AL+hErEUjVSAW0uzC2+ADCEeQXLVW5lyb3P8aLMEAGlR/FeTTlSuiS1Xiotzxl65DrtF3MKV8tS2sgHTf90qCEs0@vger.kernel.org
X-Gm-Message-State: APuU4Z9b4BMM8ysFdgKc1+kJ8ix8YHSYDJH2gl9Ns9laiayGNrpDmNOL
	0Q+977rDyRcoVSW3ktkmCClxN3OqKTOUQQF2NmABnQGn//zCou45Z+qvGsxYt+pTIz3pckZfJ+F
	fJ8ZJ9kOjhdozwB49t+O5QhFqn56o96apWyQL03jEPIbxp3I8tq6Rx6QtopsufUYQvqsT
X-Gm-Gg: AZFdTZfWVcheRdEsTCtiFh/Kn/i2XiXc8JGLr2vjBnzLjTSeFejk9gRSmaQbMQFCsR5
	AEV3uTNYX+QFfqKfEMp8cOV1z0Z6Mi9CJy2gs7D4IkciuxEs/hVwpsPPal/p048JPyKCNfEby8A
	I/S+FjdcXEs0DuCPztrFg+BieCmaCZ7BgahPAttMpwqm5I9LxtX/tIB4BHEIB+9o4qhgfyJYgBK
	rnwGWAlU4cwyzAuP8D9YGDIVGMA9iu7MCJszcf1bqa8iTiOx5eME2XGpX4sUNdXaWEQyI+cEGQh
	HHfqz39QiLiWJI2NOKbUZyEXXIYN2Fq+PwnwSwD2i8d0uKCEh1wxEFwz5r/PNexatuLADp0iiFC
	c5GjfI6LzmdIpq8b0k3DZULomc01deKTeLvgn/eRn8ZL4jYOgT01rcimy
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236934b6e.4.1797005107136;
        Fri, 11 Dec 2026 08:05:07 -0800 (PST)
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236899b6e.4.1797005106712;
        Fri, 11 Dec 2026 08:05:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf14b3sm96103366b.86.2026.12.11.08.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:05:05 -0800 (PST)
Message-ID: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:05:02 +0100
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
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration
 fails
To: Jesse Casco <jesse.casco@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nQXDI3JUYFgkQURmTUpsrluwAT292z3m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX8VRTOsP2xsHw
 C5jQyZ/w8O81XSlAMZL9tSv67mLBGN5Gl62aYw4hry83VXLY5XvtX7ZpCho/jvJZdVq3vFaZqsC
 PZQrfdvzhKmPYS1kLaE9mAgNXXLEASzxzD1uA5oGQIzSmGNY1vshVHs7jj/KwT4xWBlTV8toxiI
 pEzsH9diJGi9qANT+GuKlHan0hcdxyMHqJ67OeEHnGgKaloltqQGn7/mfvETYuoRfWbyuz3vBKC
 fMvXyqALpLwt1GxcfZ0lZiB3H4DL7kUvSywt+ycP6o/wWJC00M8+f5H3gu3Fiz8ud1xR4b0iVlB
 oKxu0eyGpRXkvUTL+7mUdsF16+cdAZZJUFYXk9L0aQypspGDcx9pB0pH2KkBibFgwB/FAhPMtoH
 DRWXYDmYzfqdNMn7zFnedHOcPVgVhaKsaGXo8JQ8HMvS+nXIke4ikcjcBLLk2O5OalGwdarQ5NU
 aJp8QSutzNQlSShVCqw==
X-Proofpoint-GUID: nQXDI3JUYFgkQURmTUpsrluwAT292z3m
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c1f33 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=wT7DeRT3O6BQZuhCp8cA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX3YhHyGD8UQGI
 gaxdLEWo/aR0gdWW8CSMUgj9ICT35YdSRb2lCvK3/i097AWZW9OS3mnTzQl7pY3e0t992Bc4mCg
 7SPxLEl8LWTmuGcDEpABD47iYGxwYOE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/10/26 6:33 PM, Jesse Casco wrote:
> gdsc_register() leaves the power domains it has already initialized
> registered with genpd when a later gdsc_init() or
> of_genpd_add_provider_onecell() call fails. Callers only install their
> gdsc_unregister() devm action after gdsc_register() returns success, so
> nothing removes those domains, and a later probe attempt initializes
> the same static struct generic_pm_domain objects again while they are
> still on the genpd list.
> 
> Commit 86b23609d5e1 ("clk: qcom: gdsc: tear down per-domain genpds in
> gdsc_unregister()") made the unregister path remove the domains, and
> commit 16ba98dace9e ("clk: qcom: gdsc: Fix error path on registration
> of multiple pm subdomains") fixed the subdomain part of the
> registration error path. Make the rest of that error path match
> gdsc_unregister(): when the provider cannot be added, remove all
> subdomains and domains, and when gdsc_init() fails, remove the domains
> initialized before it.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

[...]

>  err_pm_subdomain_remove:
>  	gdsc_pm_subdomain_remove(desc, i);
> +	i = num;
> +
> +err_pm_domain_remove:
> +	while (i--) {
> +		if (scs[i])
> +			pm_genpd_remove(&scs[i]->pd);

Do you think we could introduce a devm_pm_genpd_init() instead?

Konrad
