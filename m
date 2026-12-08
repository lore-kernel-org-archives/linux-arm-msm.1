Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768311;
	b=pgBp5bHkvPUbr4xx6OdG+FULcprvDvMDdJKeXQeF2gZltZEVmYcc6YXy8/AWwimUy0YV
	 16P7svx4ch17WB5AmpqNa9hUJfbkJ+3Q4sQoWvIz+BVCnBDzvCH10Lws1RpqPUecMRVzk
	 h3UYfxcank3Z8TLBaMkhzgqjj9o4/XsJIdI1Ues5itP66tmw+gE3SMf+whbMLuF5TgF18
	 wJ9pPQ57zTH5uVofuY16cBFYaR+GuXM3edjtlBkeECplEAyIQsbGDCdUCXapJQTwzDTf8
	 +crHtPyw20AvyE/iPnjGyiZCv18l9fxcnqH7KIMNSH5RRRkQpEnXY2yooyGnCpfdPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=;
	b=IpCsEM9g4DmmKuf4Q9kAk9zJRO/wd7IZ/dPza+ai8e5i2LHc8GEK7tkQWMtSRyYNcVv8
	 stmPihQm+91ox3X/5iYwRm46hOPDXPIowcf/2ylpblq8SzYC/7fyBfOsuyBwqdmfoQ7Bt
	 TdKy1usx53/koIk+agP9NDZXUNvvK75pDzij26vBjoh4dRvom0S3RkeMtCc+baU0sdcxj
	 /Qql6RgbuKrF8klNZEG9C9HRe8ygmPUOoexABhO3/pZtDZ2rsDeOSIhO6eGhnrB35O263
	 tFwU66f0M1Ie0r4fLlZ3wY7mPh/RQgm1oRkZ2Yym5YMfxgueuhkIjse1SQ5J75ElGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LX1YQ/JW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+dPtn0h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E72606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 22:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LX1YQ/JW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+dPtn0h
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkK4o1262902
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 22:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=; b=LX1YQ/JWTyNf4ZnH
	KqmRjndETfyPoiChc6YPgp7WO53hxZQHDJNecnnhEOUd6b8ps0RNw0CTg6aTjRI3
	jcYa7UF2x+C9ZU7IFHLbbHv63B0LH0zsmOJit6RJZedgRL38CnPA2CMT6Kbf9tNk
	Zyn9f6Rs9vTvirXG6lyOlcfoaKBMCjtoJ1HaBn/G30yDaWuJmj1FrHT9B2Dqa3v5
	BtXvLcU13dK9N116eBRgeOwE0rzW0zcSSWAZRg6VtqDua9mhMUj/T0eLD6uCJeHm
	QZVI48QpWxO8W9QraHFoiRcRrHGBMeIhn1wP3Yfq42Foaszfz6vp7F2z06ZRbT4i
	9Y5gXA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekava1mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:18:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so704585eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 14:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796768308; x=1797373108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=;
        b=P+dPtn0hlRCJD0hUkNwqskXpECJYSnevf4Wy2DueGzvzB+xBJQXjWodlwCqKCmM259
         ySV2sIJxPQo7257kEPGfXlBZ3DgomKsxYPGa/G4GoTnYWpHsO4uOyjFjyiX+p4ncFNN6
         yfxz1g59WX4k65XSza+XfT68vpp/ruDK2njwDiOh/a6XfTm/Vrrkoh0ZAHVm+cloJTLc
         g/OLZ11g2ZsBicqnyrZGQWKg11RhzQHJ7MWAIroo4jEsPviOQpFa3bM2vs5JA2x9vXxJ
         tBiBRwOlzFgWa6jJj65n1sf946LYyHng3tyx73YOMPLbCrbaXVgTEgrig8qKBFPtNZst
         stpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768308; x=1797373108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=teJUeSdqo/sh2oKjXZSZkmbzj42TcUiCQUqSmPSz4pY=;
        b=uKxzx4uE3TKwJi9iFGL2v21qrRjXnzy+syQZmldXnJu0CBagr+5JiQGNKEgLbN7CCR
         fd03V3tXiXnbfKxzgt04yorsLYpbyfK8qEPNYo8N5meIZCly30CxR+3XZ5qA6162n1ui
         hxdDoP+CWlOMHoxGw3uVJyHLyVG+Gz2FJJIDMk6v+odkddGqTSxwP2LgXZveJk15oqb4
         GcPqXrZh/1B5PY0FikpPQP6t7SGNtFan8vAUj79/dtNNZpQd8bmpHbxJq5uZA08zQqh6
         9Tl48c7oUYsbiyF3fCeL/0AvG8VvTYCvMAJw+2QSWt3rjqytFeQ55vF1mera/eetZe8a
         8Mgg==
X-Gm-Message-State: AB4q+uFRmBvJyalYmWS0WaXKyzuM6rUNGNvxzuCjoOVkBwVPGN+dWnDZ
	eBRdF7UKk6dKSd3ehYDBOiOPwjB1LOdsZEHq9BDfecYF+x5qN1vMTJ2dvPHC5Xb0verRgqmj17/
	k6dtcZW4N7SJltRvpWOr9LhIkre8bp3YGm5/YMRE/7AWkJZUyFFjjFXVBVNuj5PYiR0lN
X-Gm-Gg: AZFdTZcv+eTG6HJ4HpSrZXIS0QyRDh7I44eNHp4W5lJb7/ca7/bxLCS2HsQOjA3YJPe
	Ra7+JCi9uWDlt/TyXsxgB4fTmIYSoX3SFiVFSJb5gsjAz9KBsMCCzJBUK+bIAAIOb8OhtYxeQ8z
	61bL0AMeaeS34pMumft1QGSLYCnYfAUf3/xNICPxD/k6kfYOiAH9AJ8QYZTLGSvYrDxWUbsnSpy
	tdgotVUztv2r57KHrYqc5lAD02pjCNg1+oEGp7FGigZ9WiOTFUTkRs9x3MrO74W86ZBif/lF17k
	AtLgIEivfho1sbGOTtbxLZoeogCZjmRbqHY6+0TfWjSHR98PL8QKKNOiTHLRgNsWNCGhQUWYq+O
	W/dv9NczbMsxQYgERgI/h2aOl2DIK2MXW8ijBvkUzvAsegbpKd2CRYqpL5fD5J0nTEPCzkW61ZT
	baUE55LlsQmaNnHebZB4Svmw==
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr714315eec.2.1796768308204;
        Tue, 08 Dec 2026 14:18:28 -0800 (PST)
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr714298eec.2.1796768307715;
        Tue, 08 Dec 2026 14:18:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm786083eec.23.2026.12.08.14.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:18:27 -0800 (PST)
Message-ID: <2b9f9b94-b37c-42f7-8b96-98c06e5040de@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:18:26 -0700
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
Subject: Re: [PATCH] accel/qaic: Free the DBC buffer on management transfer
 errors
To: Haoxiang Li <haoxiang_li2024@163.com>, carl.vanderlip@oss.qualcomm.com,
        ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
        quic_pkanojiy@quicinc.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX9KwFBGBbWbCo
 maAtN0ncPxmuZQVKYJr90mBy8q1Ilo/Oj5PuJg2Rvu2N1mBk/36biTOcJ69skH3Zw7IJtCoJh90
 ythmTcxKnwAd09Ie+1sDgp08NWLeUhvVWUpnEg9se/aDzer3P1bKaGr7qFdPKHsAaIDIea1HrW4
 FabWDUAwbUK/ikqU5rgTGgk/ai6s2iNRq5rB3e25uYKLj6ACj/mjAawoSrge3KMYACVqRLTab/e
 MNzTM6ICFi5kcSn8G6yEwh+hMP4MLf/61kXXgF62J9LguHhL/3tLbLJsFUlB46ZS5hGXkJo4Hbg
 cZ3TcU8iE0dL83RZzUqSsehch+CwT5jjrUIv77I1DLx2N9IjgQ8aCacvKLKjq0SimVMS0PoNZPL
 BBV3x/Z9M7VMmBJVJdCxbtl9caqToLg4B6QdrQ6qg5QIC1OmUyN+wmbmhVbQWWTgy7vux/15BuI
 d3YHtIGvbaC7uW8oztA==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b188235 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Byx-y9mGAAAA:8 a=xihAb1blScg7nVjYJ3oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: SlR2oI8UxTRh4l6Ompuf9MKkRMUTC0mG
X-Proofpoint-ORIG-GUID: SlR2oI8UxTRh4l6Ompuf9MKkRMUTC0mG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX1Un8zbHZjCEN
 5qrMbQacENqwt57wmsJ63g0VTxNbm94BEvFOoh3XVgw4o6XXclrzIXQv8EEgGFTmcrCLuOPYaY3
 ZPxwQi3V3kJLhey1LnXH3Q2aMz3jw48=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080081

On 11/28/2026 2:33 AM, Haoxiang Li wrote:
> encode_message() may allocate a buffer in encode_activate(). The
> buffer should be freed if something fails later in qaic_manage_msg_xfer().
> Add free_dbc_buf() under label lock_failed to do so and retain it
> on success for here because the buffer should not be freed if no
> failure.
> 
> Fixes: 129776ac2e38 ("accel/qaic: Add control path")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Applied to drm-misc-next

-Jeff
