Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390333;
	b=fhKz0rAPnO/9AFNKpthvvkiN8geEs4wdLYAlXNEdpe3l8Nm8ULd8HfQI6szvAl+epJ92
	 5XmvdPV/jG6PhpCLNKyLAuWi83RHgctdpFsWWsFxMAK7IzZ1iW5Pnn2xVpzxhLEOK6CtI
	 +Zxztx2K2PtuEKdF5KoAPHLI0vILMarpTm62/3XRyi7xg2n6pGOL1jfYizVRFsdzoWM6j
	 11701L5H2lV4WRHbnnMSeeaKeO0eV7smpDVwknYlm+GduwOiMrefX7wG/NyD+hnSZ9D4E
	 YlqpBbz5pQuLjS3j1NGbRUlX5otAYCYOCZ/UIvcyfLilwTJZ02W9TAcjcJvUfqzg3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
	b=wetYbq6DiC9qgHBAjEV9EnJrv8Pt7NUfGQy5KjTk5+CHYdbmgIxdQEmwWCeOflZeipLh
	 nYgQE5jDx6ghg6fRzEck/FMrWIFa3fPNCt8ATfdvZUJb3o0TRFy5uxPIB/1vh+k1pbTA0
	 W1qoOcGM7Mq173RGaW/hYXZRNDg24O8yUE5SaR/dHC8v5vgNFVep/vJtnbCX9wMvOvVou
	 4RF4WoJLg3aMPot0dq/jlo/YO4LB5YHWc2wv8wPuCJrXuPrbkQJsS8+M0ZvTImfB2xOuC
	 pqmAxns1ekPBG2kPDdlMNd2KBRUVoYiKoNVpWKhXc55zB2j0nDOLL7io19yOBUWVbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blbIsknY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPwAt3Ny;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715B3606A332
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 13:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blbIsknY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPwAt3Ny
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI8Og3692129
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 13:18:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=; b=blbIsknY0rPTCJzI
	jwhS7HH9JFp0bJ2Oa0kvsaG4alUFvtJRXr0NicHsj9MUtoTwZgoRSPO7hASEw/pZ
	YMxlXBW6HTE29+kOIabTOZ7wB2XspNUr8z2u/IJjAShLqGc6F8YACh3LqP+YLZTT
	RW9NUOXt7le46tBfJVqoJU1LRo5Uth/aPwcOxNkfAz4LhB+c9KebpxRClDHbL3iZ
	X9J261HZBzr1sN8xOAX4p/nQqAv+KquUzz20PLtGSSqNylSiBMf7vG/35rb/yzMt
	AvXo9wNeTBp2zOcosZYa0NlV8DF6yNOUMGh+gn1a1unIDNXzkOb9BKKuyngOjOGJ
	lV/q6g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qsdpm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 13:18:52 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so651696241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796390332; x=1796995132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
        b=VPwAt3NyCNuwPQBMAfRAEQQrQomBI0rncjxiA1WJH2UNynbjvz7Njy8p0vpP7wE44d
         qWL8EIOJVTH5wrnLHQ1IWaUrkw4yYKTdPJJibbpMlaEe1vtXDrVgsCAVhfN+tmihgcKG
         04CaTL0dBWMzy5MhoB/zqD7+du83E50jrq9eBkyPzNnOMJVPUR+4Pn85xsghxmm6o2jL
         mJnzyndAKtKwdEAu98ElrvuVwOQxTX2rhcLepdnFT8/7ZKk8BIrp/gSvDF2+61qTXDGz
         hrNdH8YPkQu1+PSfnc8ZVHgnoiHcmjFidzRpRyYi93qVXzifJ3FUsdYf8MHNqw1yqrXE
         l5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390332; x=1796995132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
        b=TvaiNmUuRSuKrMl1YO3PQ88IC1XKpU9UAEXAd3PQW8A0oJxtTY6GEe2h9rUxguFPXp
         U+1L4WCJp7SDN63/wvJ8SiDOVTrBEFsjLnmOFwh1SOIXTnCYV+Xkga7OtvwZX1K2nUAd
         uhNowbXT15WFWBL6QovD4Cky1NFEChBBGdMAxbXnb/HF3tO0DVjPaXfNOE7zK3eF6OeB
         HkW5Nf0KSqvHM0xtIjMJBZ2s6LtoCo8JRj8NwiqBItXPV/dDq6lm3iycLUqAyTNUSZn/
         Tnn4XpXCDe3hNPQVKKSxBCdXo3i5ZByyYGdkeBT8eI3alpSv1uJtN1zNlon/w8lbyAcO
         Jpcg==
X-Forwarded-Encrypted: i=1; AL+hErGqmGNWL9V6rcrOX6jue7CvFfYUUIqQj44PudxBFdYGFtTi7r3IEcjkODPLm+UYkZzrmSewX23aIbUDEdw+@vger.kernel.org
X-Gm-Message-State: APuU4Z/HUTOYNU/O0Ag8//KzJMnSpgDP4DhOND3a+BMHpF+r84GAicgl
	9oda20xUr8dudILeStOa+6L8mEDMmKv+vQUO/vACGHBlGqMjIOXS3TfDxpypy0HXEunpCEnRpM5
	PJZzo7/zfsxkTvf7Zmp5U3n6xo2Smv78JWz7/jVvWIltgF+Qmox+YjNOi2DYU+t8RcvN+
X-Gm-Gg: AZFdTZcS2nEij8f3VkjoqYvMNKdCkzE9E/uXTPUZJ7iMErCMm3Vz0PyqPQPlNQ7GcbP
	+1mVV2T4JUdcPuPGS6I1bFx99dQdaq3qpnq/73D8hxauSlDoYqorbrp4nAIFpET3Q85ynJxJm+F
	wsBd29cT7za1UY5POKXoREXd8VvpoCqVpecLLxzjAi03Q8QnWeEpELn66NZ3xvCChPdsJUKOdFS
	PeL4/rRdk0AC6cBYtM7ev5mqDdYK32N445XacDCKivMe1X2S35lms6LLuCnF/MIai1Zpbz0mcdS
	46s6s2Bc+wSZI9eo3tT0UN6Dur6xcC0pCGATThRjFqiXaxiiGTSvAWT5hvpbBlHDh8ceea5EDQh
	wjXAvuLWhrDOkwTItQEu1+nEA43Xzma6Y71Gta7+UwasUsmrsHfXguS1Gi8uY+4EtT/I3wrXYVG
	aUaEt3f7E0P4A=
X-Received: by 2002:a05:6102:8092:b0:7da:c57c:d4f2 with SMTP id ada2fe7eead31-7daec8085e6mr1626946137.25.1796390331463;
        Fri, 04 Dec 2026 05:18:51 -0800 (PST)
X-Received: by 2002:a05:6102:8092:b0:7da:c57c:d4f2 with SMTP id ada2fe7eead31-7daec8085e6mr1626909137.25.1796390330861;
        Fri, 04 Dec 2026 05:18:50 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm5468905f8f.3.2026.12.04.05.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:18:50 -0800 (PST)
Message-ID: <cdc3058e-4caf-4874-95de-d5873669212b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:18:48 +0200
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
Subject: Re: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12bdbc cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=roehnrkoG0YElRrradsA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX2iBWI5EBAlh9
 mhNAsdF5P/0c9TdaVIbYdCSt1JbJ3KyWWe8CesCv7e69BsurTqnsg5OCBdyClKH4OoJ6K44sIYs
 rsinBrI6+qV3Stw8FzvQbILaCMDpfyngu7T+z3hgHAnNwBiooT+khLFOlxL9YYHy5F2hHYirVQh
 wtai7dQHC+zMcxrnLpeK5I+YgIhuRpbMv1JFSpq6fNDbTDQ4dcqO2zd4zCinQgPavLyOKrtsNNo
 ad4wrAnp8arlu9zQdJBNM6ZxZWQI6W0SW/nvuIZy3x8Srr7fC6u5AhdQ/W1EtjJ+t53GZOCC/uk
 fDRsolKz8ocnxEnqWhBCBl1lUc5Cb0AeqwFijtRPb0kfSfDOURiZy56+bJpQ0rzgB/g9tM5G5oV
 9xtE/jW9kASaT5FbtFrPd/3+aT15DBHGEqdacROktWCXfpJ4ZY7647OB0UMHIJmGVvuskOxdyqo
 xUFv6coEMq60reEiRcg==
X-Proofpoint-ORIG-GUID: wHMQU3IavIxfQ2jXi4Q4DZVh77A_Iub_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX3/fXnnMBzdUO
 WhZ5wr3K5Kk26L+tfYoAM71l2o52VRCZIK1D0vLrA4g/kZmyFLq/GWGrY4huw1Wa1YJ+SuR+nV/
 jD3im5WgXweapjku8cAlRm8jWtKmNDk=
X-Proofpoint-GUID: wHMQU3IavIxfQ2jXi4Q4DZVh77A_Iub_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040052

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> The CSID publishes what it knows about a frame start and leaves a
> consumer to read it whenever it next needs it. That is too late. By the
> time the VFE handles a buffer done, the published state may already
> describe a later frame, so neither the timestamp nor the sequence number
> can be attributed to the buffer the VFE is completing. With two frames
> in flight,
> 
>   SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2
> 
> BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
> carrying the same timestamp and the same sequence number.
> 
> Add an optional callback, invoked from the CSID interrupt handler once
> the SOF state describes the frame that just started, so a consumer can
> act while that frame is still the one being captured. Nobody registers
> one yet.

Just to add i am not in favor to this kind of notifications. Apart from
that it is called from IRQ. So i think is better to have a flag and call
directly the function you need.

> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c | 15 +++++++++++++++
>  drivers/media/platform/qcom/camss/camss-csid.h | 17 +++++++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index fd53e854454a6fc9d7cbe0c946a852a6f009cab3..b237eb6a47c59626f33ed8342104b333dff98e44 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -1400,6 +1400,14 @@ struct csid_sof *csid_get_sof(struct media_pad *pad)
>  	return &csid->sof[csid_pad_to_port(pad->index)];
>  }
>  
> +void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv), void *priv)
> +{
> +	if (notify)
> +		sof->priv = priv;
> +
> +	WRITE_ONCE(sof->notify, notify);
> +}
> +
>  static u64 csid_timestamp_to_ns(u64 ticks)
>  {
>  	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
> @@ -1488,6 +1496,7 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
>  {
>  	/* Read before the sequence number below, which arms the first SOF */
>  	u64 ts = csid_hw_sof_ts(csid, id);
> +	void (*notify)(void *priv);
>  	struct v4l2_event event = {
>  		.type = V4L2_EVENT_FRAME_SYNC,
>  		.u.frame_sync.frame_sequence =
> @@ -1496,6 +1505,12 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
>  
>  	atomic64_set(&csid->sof[id].ts, ts);
>  
> +	/* Internal notification */
> +	notify = READ_ONCE(csid->sof[id].notify);
> +	if (notify)
> +		notify(csid->sof[id].priv);
> +
> +	/* User notification */
>  	if (atomic_read(&csid->frame_sync_users))
>  		v4l2_event_queue(csid->subdev.devnode, &event);
>  }
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
> index 4925ea714aa74081a2b602f08696734b1087babb..53c82b0546cde02b07ffc6f841ff02b8088e3d9a 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.h
> +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> @@ -168,10 +168,14 @@ struct csid_subdev_resources {
>   * struct csid_sof - What the CSID tracks at start of frame, per src stream
>   * @seq: Frame sequence number, -1 until the first SOF of the stream
>   * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> + * @notify: Consumer to tell about a frame start, NULL if nobody asked
> + * @priv: Handed to @notify
>   */
>  struct csid_sof {
>  	atomic_t seq;
>  	atomic64_t ts;
> +	void (*notify)(void *priv);
> +	void *priv;
>  };

Just to add i am not in favor to this kind of notifications. Apart from
that it is called from IRQ. So i think is better to have a flag and call
directly the function you need.

~Gjorgji

>  
>  struct csid_device {
> @@ -298,4 +302,17 @@ void csid_sof_event(struct csid_device *csid, unsigned int id);
>   */
>  struct csid_sof *csid_get_sof(struct media_pad *pad);
>  
> +/*
> + * csid_set_sof_notify - Ask to be told about every start of frame
> + * @sof: SOF state of a CSID source stream, as returned by csid_get_sof()
> + * @notify: Called from the CSID interrupt handler with @sof already describing
> + *	    the frame that started, or NULL to stop being called
> + * @priv: Handed to @notify
> + *
> + * Unregistering does not wait for a call already in progress, so @notify has to
> + * cope with running once the consumer has started tearing its stream down.
> + */
> +void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv),
> +			 void *priv);
> +
>  #endif /* QC_MSM_CAMSS_CSID_H */
> 

