Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553509;
	b=ZmCsPXiB6DqG5IH/iDSn4rElSiIHc9l4lkO/JwFq4OC2f0jWnx24mj9EjxusDPXGqEf9
	 g5DCoCYNLF0Id0vDN9LgTjxownpcVr8LAhPxpIFfQF7Np6G7ySvHlo+VjJkPTMQl23x7g
	 E43+w/Wh4DKII9b085t+67MIV5dWB1Qelq4aSSM8QZ8Lo55SiOf20wxr/1NNKZipB6wj/
	 W4gUqMNKqsW2Sll6lgxC0TK7N8yUJ4j6kcui9s2JRqsrwrqK7hoIvaPUL0monMQvAQj4/
	 VVX1mm7rrJeODnrcBkIHcCxvm98fQIqRkepXv8s92d3Uty6QdmYX0eZ1yvrP/pixd9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
	b=s2oVI88naxNYnh0zzhaOr5omL3uDJvLx2doAd666UshcxqngC/yf5iVBcqYBrNtUJZ7E
	 VyRPWwxkPQMv33g2o2Uwls520X9Blk6wPQIR3mUzEvfmjhgga26jWr+r2vqgq3g23sLMa
	 FvvYNb0cqrfE4wrTwwJjMnrYYcCztQxJXsFucYu+16wSHzLYo2hVoxdzW6y/Hp8f5Z/DJ
	 WcwcrphehXv9x6radQFn3YVu5siIZyknK+LlLzRKvd/1mNbk5MXIjRlc+yTTKZ2ntlDaI
	 BEJtGcKFVpKxFVGIjg/LqywU919+lD82Yy+sq+gUASjn5Qo4a3hbR/wr5fTHglXW48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kGyJaXEQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVAbIjX4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD544606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD544606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kGyJaXEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVAbIjX4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKs8d251692
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=06oQr/e/56dv0xxJKEPN3m8p
	UbFt6LEW2r3uwpEdsvw=; b=kGyJaXEQVxQkq/Dh/GAi6PeJCyl4QblZJkDGoC//
	WNzfqpNT6kZ187W7fD/rR5JxC/aY+AKz8RLEVxu0Yh6cxup70unPKxmFUtzaBt3J
	C1VqQGQSrO8J5uuM5aKaehpX1ZnK0DnVDL5/Uxy+5bDQrahh3/imZP6usVoaRrjV
	IsEYHExuYiCyvQlrv23gMmqERhj6E/ps7j3rZydpIYOaFZiaVWbAbxlhC/Nx2vCV
	6ZkITZThsTxNPYI0+pUZb9F8n5PhaFopwvekE6mScbm1ByiokPZK63Bpdb3FpfUt
	UalA1V/mGpcDnnk1ddgV9KhPilUWZKJqDjlsmgWX1UCNuQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk53aj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:38:27 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d44e2cebso32232556d6.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553507; x=1797158307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
        b=iVAbIjX4XLQsxCpCi4HW5Q99MeRhKMiA08hb9KnKVn8zEIm7A9GOkFxvGT4ibMuPVv
         kauS/RJv9fa2UR/6xq+PPZoWw1sdSo+dKtIM5nRtnvAHL0yKJ5Y3Jthy/nYv/vggiLRp
         CWym/H0Wt/zdi5Ys1cZl0w69Fd2msGwKp2spA8QUFWUuC4+M4rLrbPTeeX/EXJpUvaHY
         p1UEJubG5bYPR6rJ7Xvrjb8JkYrsnXfvu/Fro6avjFMFO6aSApMzDZq8/oFyHl/0cbFi
         gXPzSyXOZ8ULQHsEJ8NHqfK+pti39tyXS9QeWx2owG9bc/0bZ+uDNYaoPLBGFccpAAbf
         JfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553507; x=1797158307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
        b=DAhTagbahQpfwLv9sebsJFU8E2Zv6nlamHO9EaMKQg7I0nV5TbCzRbc8J1tAMhekG/
         xe5/aJMV+v2TjioEM2AULYNdVIdAt8UJ3tiDa5v5//1x+mTCDF5jdMmGzGlB3jbShK33
         qeUKXCva2s/BkXPD14Vunlw9Axrm6c6ceHp8D6207Hjwe0LiKiVBpsB2GmTLZiLQHcnX
         9TWkIIbFvEoUzZyaPelHc71dp8Giwm8r0Sh9Jm8gzCtliIneoabw+BxnAw6sbXOR/HAV
         pB3p8HkzzMacwmDMLWSzst7ZH71lFnlHPKRm9xnAWONtg3KwFC+4cS9Y2tYZL8lNFDs6
         a5fQ==
X-Forwarded-Encrypted: i=1; AL+hErFS4jxlqzq7ZbMnBV/ziwSycMEXj4ZrTfU4X7QYTAaGDbCYRtldjrYh6HckxTsxnzLNTm8vNVwrPGHzpSf9@vger.kernel.org
X-Gm-Message-State: APuU4Z+isIcoV4FPlGF4W8OW5MkK2Irp6wAo9lUH7E5ofd1LbNWJVPnB
	DGXEvEB7O3DKDrZVd1ICypyb16xEmAkYxCF23NiLVy9qGgcRjrmYPIhTjOrqeVZ34jhOpTIvII8
	gPxY7nfg6EkV9agj4w7oq3uKgIdUy4wqXHtEAPnwcaVE9e7wX5xDSz9WFv71AWw5oNVZH
X-Gm-Gg: AZFdTZcyHz+1FGVBcjkFgxv/Ow3FVr8uZnh+8PoXn50/wXofM/yAZ/XYX5AfawyfkxX
	9oVecFQSzDWJBeqwwCRQglBv3jTIgTQHDHiAAzFaYBeGMM7NLY/8aUKdtLUN1egaLsauPksc8Cu
	2ulGuwwTv5P+TetoHpDtsFNr8zUuLqacqXLXvDzzrLs3J7+lFVfpQuH2ZYPpXbUhyVBnaqmEawu
	YG1mUoHgPvdWmfY/2X4NwpjuD9VHSMbZSje1QM/nO8DFBKqJmDHPeIplEvfLE5X21fUp6r+/RK5
	o69fana2NnCN9fLkuY1/arl4vZvPASRwCzQBXDehOIUNKfbGhFNIlGtJpdBCupetjLz74BglVK2
	rPufLELzTzBH2OFW+5E86phk41ozYGB4OnXKSxYdTReBzkkhP7x63WFlwr26Aw2I0OSrroMIaad
	jLeUbJzJ7zagpuBCF20E8QCHghNfkZbsBc8imb4RKxBAG6m12o1Ufdfo7hoyIl
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1072215485a.5.1796553506767;
        Sun, 06 Dec 2026 02:38:26 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1072213285a.5.1796553506277;
        Sun, 06 Dec 2026 02:38:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a721f4sm2205514e87.37.2026.12.06.02.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:38:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
Subject: Re: [PATCH v9 02/29] drm/msm/dp: add support to send ACT packets for
 MST
Message-ID: <4fwzyimpuiwtkq73tfnta5g75ny4c4s654cz3eusbt4edosuog@64lnjtsmxsp3>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
 <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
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
In-Reply-To: <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX3MJsNFvhJbo8
 pg9h4qhgbgRjOXjPTKmKDnBnQVFv3mDueVqVVKmWbmYI2O6EbkCvcrfU+6o+gFYN/ltLbfiZpwf
 MQis4j1yvMr/xqFbhotGyei9hx0UQzw=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b153b23 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=COk6AnOGAAAA:8
 a=EUspDBNiAAAA:8 a=CXPGfuEPe1jOflqu_poA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: yNJC1jC6EBeTxDmkz0UBCVqRLW8HgI-w
X-Proofpoint-ORIG-GUID: yNJC1jC6EBeTxDmkz0UBCVqRLW8HgI-w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX3JhdxEujReVl
 lAy836Q8WmoflZWBkda+9vmQ4jZDNpHQ+pmfddpHzsuiKxbSuGnCgH6ELKKxfyLHSsyT+aA3rYZ
 Uv+Za4pWdsOnDA7gLxp/rg+tQ/XIJS/pLYcT+uP6Qbmo+Tzda5rUU4BJGkzKdyNHrisR+T3x1Z2
 pBgE9OUAi5fI3RdLOj6rbsP2LIljvTHrH4EAsTgHh9jUVP0seqRFdKm8LzunacY2U6PF8IT96KO
 ftosPV+SzKAGH8s/YiZWvoiCY0EMsw4m6xVLYICxbpKPAeaVzlf/ThEsRh6eOPHKA1c7FHOG92J
 7PMY7NwybDw3yHBv4BvW9vqT7+fDvbvAlAvd+X7wY2g7D390UAXzYRA+IX6ntVx4B95006VdukY
 IJPciAgo4ycijaEeSCgWs7tj2fqfm62GsDpMTfcwgqRy7P3Fz5MKHe5EVLZq0JGQuZVQB+Z0CGB
 xk5PmwzmHnjAx3s2hxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Thu, Nov 19, 2026 at 04:24:04PM +0800, Yongxing Mou wrote:
> From: Abhinav Kumar <quic_abhinavk@quicinc.com>
> 
> Whenever virtual channel slot allocation changes, the DP
> source must send the action control trigger sequence to notify
> the sink about the same. This would be applicable during the
> start and stop of the pixel stream. Add the infrastructure
> to be able to send ACT packets for the DP controller when
> operating in MST mode.
> 
> Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.
> 
> Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
>  drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
>  drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
>  drivers/gpu/drm/msm/dp/dp_display.h |  1 +
>  drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
>  5 files changed, 56 insertions(+), 4 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
