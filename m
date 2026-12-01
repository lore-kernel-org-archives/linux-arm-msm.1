Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126404;
	b=FYRQrSZuY4HxfHRwCMVN2l+uwGX/ngSc/Yj0LoRd7KpaDe21A5gWT4O3cPfWzJhnE/NY
	 jCj+9yF6l0HQuxA8TQR+mZt7qaRRgUcLSfhl6c+/p8gaBz6HST/5oWQBuot97bl4OWE2I
	 ZA2qAmGr5vB2g1bzi7C7503MrkN1q+xwKpV3qQ4Z/KZTEe6dT9+8YWF/s11kr425Cs1QI
	 fLAYHOs6/utWDtwN0j1fd8vVVWHW6FC6cCTjbj6toQRi2brZBeskofalHqrAo9zKpuDT0
	 aKh5N+eKmGEoGmwtmF3bT+cgsZl78VnEiH0LHd5S6VMwnQ9MDKZm3+baxA34JoOfHSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
	b=ufAaNPNYxogoXfmMQI4UOxT8vSZzFiLe7Ud9uHihtcYaRcFOvkV1NYT1VFy9q04o4vc1
	 BZPZ55uS48I2Tqlqu5iGFFeOe+XF8slcpIZtwHvimEXfcOujehrWtpkXkQMNWktRRyd75
	 ZjJN/q9/PnvblQR3j98mu3MhVtAIqhYnNgv0mmCXBsDFq0S+zNhzoeL2zhfZK6WW9MzWV
	 /9sNBJiJ/6LCr9HQB5Q9bLzTwopIIM9fuOjXW4vwbAKiH2yG2+jjGSqn7Lj0We2K2rn8U
	 qRJalCryXDdVFdJfmCpnHQj+rZZF4dHddKh9v30hvbthiCX9Nhg14y9cr6MLjq361NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLEdgvt3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjZ3Zw5R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53586606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53586606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLEdgvt3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjZ3Zw5R
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOAG1483737
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=; b=kLEdgvt3cNEp/Xl9
	WtuYISMUtuzJvTjWv/9fBn/IySQiq4tt2oVUpESuP2ZzW+ZEvojabr1h4sP1Qx6h
	zYNNgzt7/0NVyRVUqR3I+Tht+CSF5Cq36NcyOoPB4YNOOfOc6WEjR7sdy5pKVN38
	D/U7MLZxmTvI2TfqpdGYch88LxcAO4gIMUPBNTSJVLPpvhKzKOlc4aAE0eR9Oem2
	t9O4miqiq3MjRNelHjz0F+9+k1JTYKCCkcybze26iTy3A52/bparogrWNj30dLle
	DoXTErHdQ2mAy02kQPZu5ntn+wOZx9rNXg8W0vHjRbDq7rWYLZp+ftgivH5ru6f+
	DzXmAA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4spnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:00:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949d87937d8so59273185a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126402; x=1796731202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
        b=SjZ3Zw5Rthue3xzsWi686CeqVxptcOdK1OJp/g5bdZAAInlbfu7/YFSZIh1OmmFpmp
         6p/kEUA0lX+Vm6pbd4moJtmuQDo+0B4SlHHG4IYYgCiNwZGlLV13e6wuchP7OG/DLLkS
         28UJu6r6/hHcrZkdONlXSpNVBDGIVHmPPZTXypUF8HYq0Cv24xC3d5YWfwIOT28BCubc
         GMZ9RxJBcxQZi+KImOjXOJoKu2TTMQ+A9DPuhi31rpNDCfMuGvb1xXAQ76FsFQ4k9Pwt
         o5OhWb1WNrv98r2C7EhFoH+RF5+aLTbBmYAc9WupApz0Td36N24Lqp45VW32H4B4T5bK
         Lcbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126402; x=1796731202;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
        b=XyrrddWIvroqb60YPrsOGdN8z5jh7rcinLPmAl9ySAqY5klTIl0PVILBRiSqcvmzWX
         k40355y50wKSgi4k55CaY86xBqgTd8g0SroQsxsD76bOK2j6+XQl2Y/cT5ygdfvfTSwS
         08sUTMe3pN5nzuHCRnz8kuZmOPn3rjmz1pCO5ez5Ij0YHSdpfFFgLsAaP6xYCMMSnW2E
         tdgKTRb8359VK3RhH7+WnQxlHYQUtkLj3jNyPxdBG0QeQnfdflUjK9nVg5ItxES5S1Lv
         M+GCvFXpc6WUhG4SXjDjxpspfB6jOj7JtmezS1QjSSsSo7ZsGZqUkEF2rxxMBxzjl06Y
         6qFQ==
X-Gm-Message-State: APuU4Z/C0LEw4PSpa7JghHee9RCOZkSzl/cBS210Uppi8vfsTAGcYxK4
	JRGdZNoxKrbf/TiEBmwVBSjTcfPSh6g+9siX7oM24BPRx9Lu/3nMP03Mtqw5IUnOtvxrUEhbRZy
	j3UENlYNqc8pOz54/kOF9VQ4GpSzWJzOPrD4j17RPAq229U1hSPLdEzHWfQqQJXu9yw94
X-Gm-Gg: AZFdTZfmT9CbORkLiGPSFX9s3Mz2nnw+lKQE+eUSsDYgG4XGewGoHKyQAUuwlVvGlfk
	AXn/lt087IZ89dSn5YfF7jQUgHk96ChMrMDR7vB9EBTN2ggVIK54fDrGvifz7h+aG63BzDoHasb
	i8UbZqyR+Id7RhN5E75Pci0mErgRiXaxpawZlml7sLuEJahUxIW8Q7ptJQik+BTkz7InhnmU08l
	RkRYD5DkzgsezBViF0IpWtZSOhPkRLqnWIoY8u8712mdxIOyq6XJo9Bg9pEA8cnYdHTiSPEtE8P
	8X6E/4ck9XDMY2uPK7cXDaYBFHbjY/fOk72xVIc7S34wcLFvvY0/mL89mHMK85GCcXGL+Nonz9g
	DuHXYlTXVfXfapyztrp7FpZLeND/C+hh5vXSw/i/txpNPRB8Q1CudxzRGf2+VFIco0EOobQ==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6691650485a.4.1796126402412;
        Tue, 01 Dec 2026 04:00:02 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6691644485a.4.1796126401893;
        Tue, 01 Dec 2026 04:00:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00232sm1282307166b.12.2026.12.01.04.00.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:00:01 -0800 (PST)
Message-ID: <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:59:59 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX0jiaMUnVSQaQ
 iQeolGjoVo+kjpzRxJmz3qgoY3/6FxFolZ9MwAVY9Bi575h4kWpkuSiZxtnyznVvOL/GYrrKqKT
 QmuAIkPUxaEBKMY7kENTx+TvLE4OLUPJWxKtNWXuNF95iIP0l4FHi9VbOAXPESuwNvYtwUr9/VV
 lRRHLAdueRl5xeOYxPiLQtndTRUUlhtuT/0oOBQ0qkkidOpj0tUHniI2fBnNLbD+ORQfHmAoDZ/
 iAMTtfIIsVOQk2kN9NTWdQ2K74uup/lI4CDJUQotuZ7HkHFpIYr/9r3u36FZi4W+CnpNF/ZmWfE
 EtzR3dVtRbEycoVAokVHKFQ8xZhACTxpSENxqgiUUKWXWazNpir/vX8XbKCUAiGMWJio8KYRHJT
 SnyYkacmkNeqs8a0PRpQIZtCq9Cb7ChYoe+ywuaZK4suXM3ysZpNjrnPGwzQjudbdjNZDT2Z/+q
 leTkvSVWTTD/rDeY4uA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eb6c3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Knk3v0qlAAAA:8 a=U0qAKkxXjY0eRmV3rt4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfXw6ykj5wuv0g/
 cNWr/JGiCd3kxNqDyhxapPDqC+30hku8zAdcefzmFk5H7+jyh4DjPeis3faBLQ8O8iHYG7/nwG4
 uTZBI6VWiO0gmC/VzuVPgdRxZ9G1Eac=
X-Proofpoint-GUID: BR997Da7q1NUUCx8riRWCiQyv8ZJPOKo
X-Proofpoint-ORIG-GUID: BR997Da7q1NUUCx8riRWCiQyv8ZJPOKo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010047

On 11/26/26 2:45 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> smsm_parse_mbox() calls mbox_request_channel() for every host, so the
> mailbox core logs an error for each host that has no mailbox before smsm
> falls back to qcom,ipc. On msm8974 SMEM reports 5 hosts while mboxes has
> 4 entries, the first a null placeholder for the local host, so every
> boot prints twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Check the entry first and fall back quietly when it is null or missing.
> 
> Tested on a Fairphone 2: both lines are gone, hosts 1-3 still use their
> mailboxes, and the modem comes back after forced restarts.
> 
> Fixes: 75287992f58a ("soc: qcom: smsm: Support using mailbox interface")
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

[...]

> +	/* Hosts without a mailbox have a null or no entry: fall back quietly */
> +	ret = of_parse_phandle_with_args(smsm->dev->of_node, "mboxes", "#mbox-cells",
> +					 host_id, &args);
> +	if (ret)
> +		return ret;
> +	of_node_put(args.np);
>  
>  	host->mbox_chan = mbox_request_channel(&smsm->mbox_client, host_id);

Would the above returning -ENOENT not mean the same?

Konrad
