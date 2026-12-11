Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018644;
	b=4PAcN1A6yM1ORXOysBUntQQtxJLXZErf64XjOmawR8DK2y8tXljPv726Zw+27H2S1wVG
	 Ecf5CN5LaDUEQbdmKLt/YiMxA2YCYRnMhZnHGwgIHOyZWuCJIPJVp97HH8SAQw19+RsB2
	 bKALx20/RLtYh09TzmBUFxvi4LpJzoBVj99GYU8Df0s3qalAmUY3h9VJRMuOCLgDD/uMb
	 ticxZfP+gAwXdOz+u2MN7sjXNbPo5UAreb+WzCynt39j1WIK4chu69C+Jye9isZM8qCBZ
	 YYpnFr90lCNRVFQKw/OVGLAJzu+VWNZq/cJpvGWHjEtg7Y1PWYrRc5gbBzmECNTez7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
	b=MC8e0YHHvMqUC/QaxA82bND+nt5OSH8bOUn/68xY83F49JsUyf+bEV38S8VuvSlTrHIe
	 woU5b4BgzWYCHsNQdcNTSwTaqlIzqZRkb08ngw+MQfnCy9ISzP7bYnwJUsWVClYT2vV89
	 qZa9gcrr7FOnlods6v88fEbv8aMnwGsCSFazpOG4mf9jVDosgbzwT48YyQKd71h75ayxW
	 /NW2XIdmqA1m4JOIKHs5K342oUHmStHeSw6YT4nxDAurVr/WqGYxPXlWMDHAqnij2YEpl
	 eGnvL9u48IpzUJpRnQVnOhAdvpxcFuw0KpbsmV5HLItI3fbE0tmFgj7ZtDnyp7DPGMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F1C606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F1C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHsnC23591820
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=; b=Gy9ohqxU3Ly1WeAr
	LYFX0Hdhj+0GQndTWB+jwJiWWJaNLG+WKzg7JuSeigVswsOD0BPHevMbBEp9Lkqc
	4j7N3Odo66kL0eGcXCooyP0vSc5CRnvx/1Bcl6l51rO4Xi4SM3G4lUVPIQMTGEZO
	+6ztWee2971hgv2whtZlYJdgyopzoE63MQBwHD6Z1atNWcuzF+cxzjHUpVRKv2vr
	0T7l/zdu8bZjz9rLsfHa0LYHG9f+MbljO1+bdOabEFS6jcCwuKd1sLfGarHDlTgH
	PzOOoEpi8uilnZ/9DB1qI7b1Z4t+tluLxc/XSnVsoCyQe3z1CZatQjwD3a4NUZ/5
	NeL+Iw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp098dve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1108871a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797018641; x=1797623441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=Vs634nC+K2CKnltaqd1ky3IxszOj8Bk749ohwmwYA1IwcTcG2PBDFMkylY0ILGIwOY
         pOEwUWNWl9SooZyHuNBDZjirE1kd7NvlDM1Xi2J19jXZzvKPU531U/SI+WEvoHWXoAWt
         QN9Ux16cJTffWLgfokwDpXNgL+RBpy/bFGWaKhZb+YPnBs11F57T8V9imwmatbk0Cale
         H4qQAdvy4liNNvnKiRMOZZHfrKG1cLiCvRHJxJo0+uRAPXpOBstUJ/ANYqHyoQgv8A1Y
         UPct8JZdMi+fxEdAEMP//g4HSln9z6+jG3kpIqGvmHJGYu+E+ni2L5mq7smf9xQ9ATkR
         cUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018641; x=1797623441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=ENIW9ZupMSkEQllbGx3mYMVlTNKwqlf4So58QvMYIWTZ3am6+L7l1iXkOWLLzgCjYt
         ymAXv+ko8hYf8EnGWOppNLDOMtyBdrYMoO358ICgQ4NGEU8QOwqhZFLwYI8ZaWtlLoxB
         fekRCXPcNYvqS7sf+bu+Jebao3DeaYkqUMQ4b94H0wR7dQ7LJkt5zgU5FGNWnF5eQNHU
         KhfVory/XRngKD3XHrAMyMrCULjxy5oOpy+WzWpagCV9Y3LA/4jv8ubEVylZE7fCqPLr
         UmPQ7ljJxfCZ+MouTKYkeAqzMMkrFRER9nGR2wiy1cp8LweFYyNPHHuIXi/CGm16kzX6
         0mUQ==
X-Forwarded-Encrypted: i=1; AL+hErH7s15CfKSJ8CBTA0GnzprbXhTJQRkcex1RFRWQFJyb7AiQt+d89iMiiDJmkc2SAqgFhL1/OW4+f9C34Kis@vger.kernel.org
X-Gm-Message-State: AB4q+uEYvnH6Og/d5M5xmIQST/R9G5wLK4d0fbKX0oVVtxTygbo/zjNL
	VAADGeikxmehJpekq06SDnGIcEPtlkfgXHKSA2UwYIOU6jf7USLpGbjatHvXuzZAk6PTSzL8Ew6
	rkqFcYPrpPxaSjF2xZw2S7mZ68rtzDKiZ++4u5oWU0OkTOT6lVWgNlPjlWNM6GKuDMF3b
X-Gm-Gg: AZFdTZcHuJT2DZx7oAf+Nv4epv02i8eDNXJTy6Bvle0CW6ei4uKXvqmJiLTSE/FlorO
	FhzEHOGkWOeUJHoy/2wrMf4xX6Jl2FDwbdNNjxp9UV0qhDdmFQLrS9ZKbxNU9N78rWyq7kodIms
	FeEbNbWFoRCePoiR7Fef/8LvuG5fvD6A90g87oY82zcvaQd+JfcfSS6c068xryuLdHczufGiRXe
	dlOvfBCO80dYvh+0SxKX0HqJZH9mcAQ9TJkOBUGmN34n+sxpnMARV1ozMSB9NT1FF6yEzuOvmFa
	DuQeVYREMlDnCgV8v4aYsuN00e0KkAPYgEK9KY+Nrw6CbtZ+s+pQ+6vdeUOb1QLuqnqDrO8/Tk0
	mousTp49Ah1w1XUhL1QtJk0gV8sdkopw2dMljwcW3qTGo3VthjI44MENVlboTTJgqCsaaS4ERGn
	XcfCxaPJacyO/nleEqA1Jyzpg=
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959812a91.58.1797018641403;
        Fri, 11 Dec 2026 11:50:41 -0800 (PST)
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959800a91.58.1797018640930;
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm5192733a91.1.2026.12.11.11.50.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Message-ID: <b613eb67-a022-42e7-9688-5cd191ca6f64@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:38 -0700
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
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pY_C-9X-Dugrw_68Nhj7SwACJuL26c7j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX30YT7N8fgdUX
 s3dw02thlJBt+Iiklso0nJ/sjDRkB7B7b9YP9G56njSCjg35RQ/3ve7fx29vblwwVnNyHsIEKMG
 gm1or88XDguD0f9t6hv7jZAQWtnLayRg+kfNSh04lrvQxaorfkU4JDj68EhSTga7x8Me0jetPyW
 XbO46/ieAUGMuSllXWicIs2swVn+mXqzat/MKTgQBl7aXeg4W2aLjcK3Twud795mSxOtX5U4acY
 CiRXbpHR/1knl11Sj0aYbKINqHTobXgQNq6ZjBkhcDQlhUVoL/+JiDTroEvkJ9Gc9+4KxqiR7Wn
 YTJz9AKNA8lJKGQK7rrrr8M8R7un9Hax6aIgvn5DGqWCxiGdIrJhsk9cBMkyayD8mSUkN0zWfmj
 MettZp15TqxL8UG63EVsPg5Hn+VzIWm5vqSruoQc+OsgBkQ+NGW935wuMTLZzsoR/ac6m8XdA1R
 G713m/mpfH848afUdsw==
X-Proofpoint-GUID: pY_C-9X-Dugrw_68Nhj7SwACJuL26c7j
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c5412 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX0Omc/c6GBzqT
 HEUJnqAeeXmTOnde8349Y0E5VZ5lkhjGrMry9Hi73/W3vGw/KDf3kJukKTAx2RGTRf58AwXPvv6
 3+FvZ+9rvmbvFG2GVV645YJlMBhY7HA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110079

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Looks fantastic.  Thanks for the update.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
