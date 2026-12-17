Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499834;
	b=vEmlOM7tJZmKSeZiiqCY164Sj/JxsK8q4UY8/DZqg5gWlM2dOZkL7YyLUwpTLajwEMun
	 3UXan/i1nIoC22nfvfrYOBeGt05DO2VQgsoEv+glwM90L4+2+wUEk4SqFZDCY+OOiOpC9
	 j+NKme+tZsEGfjIJ1lYK6Gdbn65EI2EGWcmn/omcYQmL+JJh6mKh268K3yTPsOzRKvk/K
	 4RKKlFTTo/9CEngLP3NWyJodBc0oDzxH8Q+v95QVV+1d/FDk9WeKWkA4+JyBFwKQjknEJ
	 GC0JLtXvNeqkSibU+0PuxEpOVw/V2QullLiwXNPKXkX0M9VYL+U2sL3aVpQbo3/C5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
	b=xpQzrrLzxmyuy3biWVJv+LzDAi3W9Z0LzrTSkqgDu+bZgz8XQFuFj4DFemsdIf21YEGj
	 xG6V39PeqQM2g7hjM2XwFjROvYbRLqIH5W/4HXwU1EujvYSAkZL37kRu2EqxoUf/lGN0r
	 /zwKgOSyNDstSWTyF2EtxrmkC1U7s45YOGhttVp6SJlE6buDVZFUcL8T3b3hzemxJEma4
	 pcwG+4etngCxSP0IXqebUfqtf53SjL9sahilHl1PW4EcA+aClbA3d0U/VhHk6k6dvgzB5
	 MhFzsh0LaO4H0rRmNRonHFPIlbpQGYqu03Ac9KzMq3ZyTxsYIw7VD25kGgS/GUlp8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDHXuHwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcAXdbUh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F6B606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F6B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDHXuHwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcAXdbUh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NJnV173023
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:30:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=; b=XDHXuHwLG5aGzQUa
	t+eWxnExcybPmI17diaumQKPzWeuoK0NPpSpBACg/3iRIzLC1GdbK+V2fnHMk1n0
	8MaG8ZwVS00pJCoNzcUYNKHjoLzDYBNhI3i6ljJvok/CpVspQbLcvQ2tn9KGqPBg
	g7k31KFtNjgtumbguz5CVbiDx+/ij037hlrXt65wmalV99Eo2LHS+P43T4wh3JB7
	IJM5PzFFS41AIsJG9iW2qjVfWfvGjZByabMps+aFLIQAXhNers69NJwE1S9t7fj4
	jYdFnMRMAmltj+cA527d0TawRzTSww4S9K6gZMGnzlDFczqOP8BKCLN+kr1DHgHM
	dJbPiA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rexk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:30:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b975577bbbso331397a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499832; x=1798104632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
        b=dcAXdbUh/kkVUuhKJzA+YO1wle3i4p91wG4dvwtEbGBdRGT8HzPEGaRtwcmR1Ggdgq
         ZKd2v04qiBBVNfPrd1v+qlOuUIgjspgJ+n1wMu5w4p6wfrvmkMp8l5nc50zUUDucoNoZ
         Db1sCuaCW70DmRQb65LlH9rKinwj8MAGz3Fht1X3t6CBAVyMXOllcmNP4pn+QvURMwlF
         02FxpfRR1zx/nuC1+cbs2TdyHfeOHT1gIqJXeVpBM6v1ppk8T84PMxi/mSt7hYyzkLl0
         ycu4YSTQ8fxuQ13VKB4H0BYtIWuldpNNkOY/MMMiRggChAYfTlmcFS/GHIf6gZigcvve
         vh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499832; x=1798104632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
        b=VHjB0+In756Kxy+rdDTcwN1QpmxgF9jOpbRAMa2VZouEAdMtnSIpHuBJi7agDQstOE
         mFOXgrH95ZqGGmiiUiTyr4WfyC8T+O45KpvCis45VoONzhgtH5fWu69LsvyTuGBATr4p
         V5EoZBOTnmCIFSbIUswRVvTSDZ+DVECbwj3aMHLWB4qyYaZDyACOZDc7DvknUVrF6t12
         HnZ/bq8p79YCQ4Rsfb1PIsNa+p4sVov8r3zLKhvByCUJmKzIRZdS612WhxKx/AXI9EjX
         6+lOEBoX57KX5hTMJzBPk9ivb5UHiMc2zXOB7b0d3SgO/E58kxpUO/T6oj6hm04HZ4GX
         P+6w==
X-Forwarded-Encrypted: i=1; AL+hErFFtce+40xGV20tdbG9c4S/l2LFV0LCP7Lo09FsFfUr47WumzhSoFDOVB74CbCKiaMAQ8igj/Y4nEGoc7LP@vger.kernel.org
X-Gm-Message-State: AB4q+uEREERljo2U+tFX9DxBUjzyOS2uTbA6AM0swWfb7AAzXa6xUt47
	6EZgjP40lNwu3NuuISdsr3mywCgKVQko03LMjIVLGOOqfKrED9ULcQq3YQ4fKOBQKtAeDFL8AfR
	OOjFW+EAqHZIoEG41LR6Z/X76tjramZ80OwhLo47zhyifKZjROn4W39ZeO47NJ8I5Voed
X-Gm-Gg: AZFdTZd/bN3Rf8px4vZMsOnYIIRq9OmWYvk/S3mXglhECExCuxyXkvCHounTxlDbZBm
	645FOFjajBdIe7cD6sWJlwaTWIbWyp7McCVeb2CqC3sWkIgQNktT3EkABdtA0QUwuqM/daP2X/t
	kvWO23QX/yKnCNrE0Yc2AYmnC0EYJ+RrXVaU74sQ4hCIpsODpku6WkwrBebJ/cXMrakDm0Wv6W0
	XdbN2uhbc1GqMItgC9kgPJP72SQz6uh0nRkrylkZrlWi5E5mZwrkCeR4G8o906P7xJP5lalTjZx
	43CLmU8HJHuSDTqZr8WYtPRllm6WKBnrtUSvKuSn+scuw/ZL11k7O79OnDQqyk5EA8ZRTbUV5Vo
	3qo+n1uQDjOvI4ZgppxZDhmiB1Jj87x5ktU1Q9qjFJBGHPmynp9dMMIbTZ+qz8qKHTVVoxrBsmg
	sSH7RknjITeWxK
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr1178891a91.49.1797499831733;
        Thu, 17 Dec 2026 01:30:31 -0800 (PST)
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr1178858a91.49.1797499831210;
        Thu, 17 Dec 2026 01:30:31 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5890099a91.1.2026.12.17.01.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:30:30 -0800 (PST)
Message-ID: <1071b72e-754c-4dfc-b929-4cce6e283e0d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:00:27 +0530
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
Subject: Re: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP
 result fails
To: Yige Jiang <yigejiang86@gmail.com>, Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org
References: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: rEHX-OvGyyhmzaFAban4-lzEd3qvOqYG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX3RKOfI8SmtRM
 9rKlOnX418jZai8wBgffRvMb7GNS+2VbtAdBbvPZmrxAOdav43+Giq45BanXsCB4MpUajAQb2q7
 a+caW3adHOUPIHyyGH3L1N0vtdKBha8=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23abb8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=QvF23oJP25ZzjxJO330A:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX5uVz8WqrUDlr
 KTdrjqRe/2VtLSalbai90hOxYzwNdIdQjnUcZvwYTwXHLLnSjeg7bfag6WuVJQkypNv7hSvi+Zz
 Aj4smWIHEQMMJx0GMatRNKpUPedtHdxRKpjA+f15gXp5KkrQyArKUzKWNBgMwgtanbC4MmuD3Om
 Y2iY/1VS9PCiUzYY2GkA38mOiTuk1ZnOPo2xyWznbD8v0CJ4E5XTIWMz1nlFXtLpPhswQKpZFoy
 Z7K9uFY69JdnS15YeyalP095eJ7OUzh6vQqsiA3LJjwhcY323yHTe4nnzHrxTq6zFLwFqhf39wp
 3FQ93ThjlTAiGjXhPOOZIshXWEdydhULgVIFgsELqT8nM5vLdakq3nGIeMPQhWndKpYDZnkY7sb
 El/mDjY0vw3LdZp5MgSxsqlDCsiGGyK1jVpZ3QpxS18JQHFQN/hmkorqHkQMkiMl7AQd8nBrXC3
 Df6KknSzKzS+YHXFBjg==
X-Proofpoint-GUID: rEHX-OvGyyhmzaFAban4-lzEd3qvOqYG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 08-12-2026 10:40, Yige Jiang wrote:
> When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
> mapping just created on the DSP is meant to be undone with
> fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
> vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
> the map up by fd and remote address, so it searches for fd 0, logs "map
> not in list" and returns. The DSP mapping is left in place, and the
> fastrpc_map, with its dma-buf reference, stays on the list until the
> device file is closed.
> 
> Set req_unmap.fd to the fd of the mapping being undone.
> 
> This was found by an LLM-assisted static analysis tool under
> development. It was not reproduced, as no hardware with a FastRPC DSP
> was available; the change was only compile-tested.
> 
> Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
