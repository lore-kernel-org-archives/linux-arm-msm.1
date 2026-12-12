Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112314;
	b=iXJHqSl90etksCgDtM21gRgIHzn8459/DlWiU3UQbW/QQHTuIO27LNXQDJesz0KHymlw
	 YX7uXGDsBPA5jfQyfOUCMqya3Hd4humWD17y3LWXdj/gzU1hh/bFCPSR1J6KCL8GQM1Iz
	 JQOgUs8RwQdb0nBh4sXpAyMJ8F82d2FCTAljjZQzjlLOiDfZ5hnrWN8aJ+BfURdYhEi+k
	 x4gIBP555wO+GENts2Ld501OqI8iqT50Vfq3cCym9fu3fUrDWCEVJ1MQa86vQREdBDQJX
	 Sm67niW4V0ie7YD3s3KOQuX7zELyv+pgk2nPzpcDPx457SZR77/o6HiNsEK3KUCuqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
	b=l/I48AYmyxSJf/uWXSgZsGLNQMDO02ZgqH2BVLiz3cOQrYUhxzYO95lGcz1kbZaS4aeL
	 qaLq4Lkqb+BbheXD0erttsQlc9nJL86EGemp9q9/V7NZorltppoUveVynCthjKkgkAX7I
	 7CP7VrWQcyDa26nNRJ6PA5j2lqk5K7Mm5//USqcUSdyt9zqNS3Ukz9F+M1wV1/0fvuBi4
	 gECfiP4uq2ktKJ7ExX1dvHmjoNhTHi5iw1O42CVXBqelQaUYKXEOwJlOArTtYO+0iC748
	 sSBbPUBn/gRFdwtg5dMqHFVtEvQN6mvU9DM3lQzlbwa/PjAwx1ZfjpBQKX8b+GauMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6Ni9nH5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqwLITW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0787C606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0787C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6Ni9nH5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqwLITW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaZAC3693411
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=; b=B6Ni9nH5PGaSBbqF
	BjkRSgSOOqVW3HioV/q/TRdLlqXjuR528TOhHm0yHQiFQtDcbJqGzTu8UAHZMdy5
	aX3Yvu98xCOgae+ryEXeZvp/X+jDdaXVZF7NyFFOoVyKo+gIC85RwSL/JJ5/TbKG
	cthPSH0+c0vr4JbKoHtyVzlr4SAtFMnZCkg8DgrExYn5LKxvVJCCDj+Fw/PGiSuk
	nNqxOXn2NcAEOpH62QcVQJPy6uF+6aPBxP8uXBhVPXbaq62h10/yrm7Q5ncSBC4V
	vHkCFgRW3lxXZgUHykFLykoDuor2kMESQd33cvxBe7w7cuqYeuoq8Qi3haM2yhhu
	u3WWAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9hw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:51:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387568f8f14so2341871eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797112312; x=1797717112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
        b=ZUqwLITWDdy+A1Hh4Q/bYVJgnnTa1roSB+fIGOrBWDn7fDekewn6QbJfpC7t4vJz6p
         n/+E2+06a/bdMjErvl5Sl1i2vGyPojC7Czc6POvAn/Eg+7hb2Wiudmxa/U4J3qA3dEIo
         D56ke4HPkGHkbbBEiAnB2nLglAnr4A+WlOtuV035LqH7qujS2zLB/lqwLUft6R5hYQGc
         YV5wSzLnxfo81JsBlvxdIS3X4nsEN52otiw8Jvsr3Dv5FFXCneef96t7o0lg3M/BgWR5
         5bq4IPL0HaN2U6/P4/XXg8gyHijRs8WciYKcEDAmH5Jj/ayWELCrlDg14/o6DbOrLaw7
         pyyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112312; x=1797717112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
        b=XCeYOVnjYnuXV+J+PDeU9/txYPzgaIKn6OKNMumuiepel8D6WbVIT3NdVKyirAMS+s
         bpgMQHjx3GBQvGol+2DKvCf21ag5OFAe/Uf/3camamvnBA4LfvY+nBzENGUf2j63PMPc
         81693I/OQW3NVeN1gsiOWl+8rih+FUz7lj8E2B4PDP084Vqg6jy1V7nRNmPtZROdLy59
         yK4zSnj7tgf/G1OwBfyaAsFK7o/DT61tUoK5uNhazxwcBUqi+wQWcmTz/99MHDrSdvON
         w2/og/9SwsuHTOpTAf4Yugu9Gcf5YeVsvX28AZhXW3QjjGzz8aFWdEvF7w47A0Bam0pU
         +VNw==
X-Forwarded-Encrypted: i=1; AL+hErEXgJLTaDU//El8DUwLoeCSUGLsO0pNVF2J+CtAf5QodVX3yhe4dEnglco8os4N0P/2ISY/+KL5pNAJZNuu@vger.kernel.org
X-Gm-Message-State: APuU4Z+ylpcsSeeKC7E4eVqZBVkpCYtwrf4bhvr/nzJT5xm5sC9Y0g9O
	D7b+VNtcZCqriPkCaXwzKSp8MUfX60Ny5UBXHOlUXePBYA0V72RYReM+Cbhc4ZKnpyNEcvEVBoS
	W41//UmwijBqpTsZVpr158dhR33cfTBamM05gq7Ys7/3/1E6xAw1f9V4K4ITbkgIQYx8r
X-Gm-Gg: AZFdTZepW5hwLYe2mjrUvJ2ohB2IUIxKkaiHpxXEDF1NVm2p0SOS6Wpf17QiphluUbA
	OUKNevDeAi/tqIwrtZL1iy8Qb39NdomjsA50RAZfxfXZj8+gcXRzCqnDY3R5JgUzo629MDdYQZM
	LUIMtKpomZ6F7IhrObLbyZCpmP064sKtoIf0PVWE9xYLbP7E4QGLE4vhnNLNNTL6phOG/v/NtkU
	9bdccmAnsMfXsNeXUOdsLxNxfkyVz+bH4/e7mDuRcg6rMsZPgDNlNmoiyElkSWWmqAPYpjFzZ4X
	n8bzLHoDHvVemwi8bhQYrkIU4pt7WxX9N6jKQdyzNZfhvSrZNzqpe1I0Tmvbvz/1x5oOMW6NimT
	PqLA57w/WYB+BjxILrtTGdgt80mil6jmd3DLT794JwQ/8E0WvCX7WRPasUsIem9pPgZGwrHrG6E
	KUNx1G/EMdH1FsiCjFexQKVw0=
X-Received: by 2002:a05:7022:b055:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b625341dd1mr1270592c88.26.1797112311743;
        Sat, 12 Dec 2026 13:51:51 -0800 (PST)
X-Received: by 2002:a05:7022:b055:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b625341dd1mr1270575c88.26.1797112311222;
        Sat, 12 Dec 2026 13:51:51 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm8962339c88.10.2026.12.12.13.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:51:50 -0800 (PST)
Message-ID: <cfce324d-76b2-40ba-b41d-a48ae3dbf824@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:51:49 -0700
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
Subject: Re: [PATCH v2] bus: mhi: ep: clients: loopback: fix double free on
 multi-TRE DL buffers
To: Lucas Poupeau <dankdown10256.dev@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org
References: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dc1f8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=HyhCOzS-3OcrjAo7uegA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX2/zu0SIQfbVU
 YXjMO1QhUDn7ogCfusv47k/5OHLA70+mqepwrKpVt81nf8YJelQy9hya3Rb6vJorL5AtX/n68c3
 Bm+Rj4nWj2v9Xbk7eqJDx8cOy8I8GUV85NiKId4NBeDnMNtJGyByiQCK/2AHC6HFtwP17I54k4l
 SJ0ZmOOWvpnoNedhiBxkXCp3jW7Vi9CKcQbvxAMveswVJvwl/BXXVHYg7V7VKFwio6T6p3LF0AJ
 YxeUTWvJpOe1K1vxTLfh0NSwzB2w90zOSEzzLFG3VUeTTjPRvwNGus3QFoFHGEGGQ73vOjzMnDc
 JLdHvsVZBJfb96gH50pHaRI7ds4NrePN91gwOpL5O+Eh5r1mNdBoSckkBoXx+rd4PyJFByFewKD
 OEifAZtJ4m2ux6M5snfWqrSA3dAz7zQdvsxUjpEYGSfPs4FntiX9Vl1vOb1jCK1XWD6KbxOfA2C
 DJcaLrotgXaQswAN/QA==
X-Proofpoint-ORIG-GUID: VuiqzBXGbX-zBLoz-Fq2l4eZvMP834Fz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX0xCjVEj9BfyP
 ZYwM6ATOIl9HAikbLJm7Fj1WUVa8X91Vi24C5qYGJxLwK4egp+VDFdD8UGBXAHUmqStCoctxgKw
 xgN84FvvKsdSTYhLAGG7FaPhyIN/whI=
X-Proofpoint-GUID: VuiqzBXGbX-zBLoz-Fq2l4eZvMP834Fz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120087

On 12/9/2026 2:48 AM, Lucas Poupeau wrote:
> mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
> does not fit in one, and the DL transfer callback then fires once per
> TRE, each time with the same buf_addr. This is documented in
> include/linux/mhi_ep.h.
> 
> The loopback driver frees buf_addr in every DL callback. When the host
> provides DL TREs smaller than the received UL data, the buffer is freed
> after the first chunk, the next chunk is then copied from freed memory,
> and the buffer is freed again. With the iATU path of pci-epf-mhi this
> happens synchronously and deterministically.
> 
> The same double free happens when mhi_ep_queue_buf() fails after some
> chunks were already sent: the completed chunks free the buffer from the
> callback and the work handler frees it again on the error path.
> 
> Track the number of bytes not yet completed in a small header placed in
> front of the data, and only free the buffer once all of them have been
> reported by the DL callback. Also ignore the disconnect notification,
> which carries no buffer.
> 
> This issue was found and the fix drafted by an AI assistant
> (Claude Opus 5.5). I reviewed the analysis and the changes.
> 
> Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
> Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
Looks sane.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
