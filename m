Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842637;
	b=gwyD/8Y93h/M0yxKdxlEEgDfUJNePD1lVmojRNOPzbxzBnhmp6Ouh9MMkmnNsFdUDPuM
	 HD9UwfmPRzsvine9FrRr2iVUgPT5rwPyabvK+dN6Fdyo8VUD8rAtNwP9nJmWEr0S+a5mq
	 vtM7weKn/JjxwPKxgmvY0wJpFbGvFR8aM3b9tcTGStYm7QWLLgAUzJvA+M1Z4orvMLmUv
	 jB37BBAxJgFThziqr8mtJt0E18OYq0HKHjmtt7H83L3+fqv6JzkIdAKS4Eq2vgTibiQUA
	 CwIsSuV2mpRdaz6ZAt4iUvFLmN+oFmbbphNmI367Tfs8JkokJAXwWAZCjxWY60z3eIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
	b=esiYO601w3QDrkwqQfHTjqGrF8F2B4Ge742BECSHvIKHSBRpT00ugMWGjgEsSL69EpNN
	 PWt2MBV2KlXhKIQTrR9b/WjHECS4TcfdTJ/rGI5SOaB4M0LPHoSxYQg0JGWfAZV5qdlgB
	 EQfYnOVc+Ek0ucr2oOgUX9KOYE2te7zx1u7bFUzK91uylQ6RFTsgVK6bC78I+n4g7y461
	 /dpK1H5mzjrjbDt2ItTvTjMaqEScS5YXVnj9VeVz1uPU2kB+0Akp3eyiKio0BnvlNWjCV
	 yScdJavYyGDytNkNne2ZMAoUK6/cP66Aonvqxfo9z44VvdAbkN0D8w1eRS8mG7hz1Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Rqw6X/sW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D896F606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D896F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rqw6X/sW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pPWC1847009
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=; b=Rqw6X/sWSRXtVh8F
	EV52jRebKP0iG42m1iHqZiJXfaVwAZd6G4w4B30ZVODGJZ6DJewMAYy0xWzbTyTo
	WZniMG3Cnxlgtmj34qmGc8f53DzT9Pt5f2JzUtDqRZumSPo6rute6/ziYGQv380I
	wwvatlD0XhJuuzFpoLJP9+Et2CgVl2NtQvSbCDQUShHfHRB6SCeQBIq7c8NSXAWp
	P5BXFIIGySwY2QtcnRWeA4KljXiYiXy11cHqMQXUvbUk4Mqq2NDlseR2MUzOM/rc
	z4p0gKihxMAkI2X/moIF4Klo+NKVP/kRs1VXz8QQjKI2JA0l2U0xeeUqvLU3OGmL
	ev+NOw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8ds9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:43:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f747a69ac6so3405645ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842635; x=1798447435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=Js19Gh+gD7LDlNGD4juFez6J8nYnZVzPO4QbRfG9lLu/2jQO35VgWmsUmnV6OFqkAv
         ysws33/v7/JNrnQFmgJABXkBlIH46MXMRo+5zqVSkNzQHQ/HhvSIvgUbFQFulIJI32eW
         8Xl4p4GGvbU/sI+AIMJEY19l7rGnEhJ6t0v0cLOCPJLJsNqf1qxW2Md1D7jHkiGyohH2
         wAcJVutRkwlKNCYX8p55dr8hweHUXpNuL+uU2M0AAHEuU0YAogHInzUNYJLqQ7OuZtsd
         bB4BlpG04F2pGIUF9EscJBsYSPG6orZllTGP2gfjH+YEHJdHKsGy6wElC/8/nnraGYS8
         VGoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842635; x=1798447435;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=dlt0Nfm/tFjIsZIYCmnIsnIWqNxRNWGm/4bnSvzt85pm43/hGlUMul3KWo5qM2YWvn
         cXpN1QQA4pp+4ivBZdVA/3h1jpRRVD1lj0F5KG1Sqdgxgg3Qbnao2taCkEWnA/MOc1ga
         x+t7piQBLXqyQXd4mSUsKyYU7gAhWVGOa24TN97ltfMae2vzrBAL8sG9e47x3KKYqEtg
         WIVyEPo0ZD4yYJ20+1ehcz9qu6PC1w1HcOuv+XRoVio3IqBTAln7iH5AWvFO1s1pKvty
         /QlMLvmNh9ijncV/v3AKignTvsSCacWFU8RKAgDWar7DLwJdF+g7YJkdi90J22u+cy3/
         VEyg==
X-Forwarded-Encrypted: i=1; AL+hErFApCo2bF3x3RjnPp9DB95t95hkbCBRl4nk3gwYwSAsqhBc7+hDQ5TBfm6L8TmskgObYFnh6tp7fJNCVVRV@vger.kernel.org
X-Gm-Message-State: AB4q+uFUqm0jkm7hzzDCg14KvyB6jTxG1WabZkK12IRNQMte+/5t2rvj
	dHTrhB6iB48m29WBUP01LLhFSL3d6MrYB6xlXf9T2HNY6TIeu0nq53BvJx/yR2m9WYYB6hTzS+g
	cJDyQbcxM6x9bUbz08vfTmZ9xRfdeYTAOBD+6HQxdqzXh8+pgEDnS5ZogL5Cc0OKWD/fK
X-Gm-Gg: AZFdTZdc0m4iJNvXZYjiS+LqAkkfQSWYEr74SWOe2HmioAhreG6+OE7JEqjJtFc1puj
	r+6qZ4foxjg9/LhXz4wYKopEfEQjGqugdIrP07+cBk2xFa43iY7Lqj5P0b0wBXt/72J2/xMBYlU
	la8hk54/zcn+2tB4IUOF9juR4GHAcdvGaoeKNcJLKSZ7qjModbGz0vHS4uSkIbazz0J6TsJeoVK
	EQA0SbT0nTUahTZeP2Cwj3RmuLrJW/aakjdgOMeVsEvyiMm3oOkRLPuFko1ABcfgyB0sLCq8aGN
	oqGokkmcQ/SwNBxlNDfl7W0J6jDlnLX8XxQvAiZ4syfJkOy58bfuCICgcZO2zQt9C93uDRv4hTx
	uMPpf33/2a3traqUCCPUsXY2A3YQkK8I/lqCZPMdE/EVeQkErK9y5xbddHcDfblc0WwT8HyC1Oa
	c25rD17Ve3f5rkqq7CBWNY5+jnadxKF4C9JVjUrzm6Os4=
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397885ad.43.1797842634988;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397685ad.43.1797842634506;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fef5bsm40224525ad.31.2026.12.21.00.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Message-ID: <dbce2749-383c-4cb7-afe6-4646863761e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:43:49 +0800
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
Subject: Re: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
 <ayFb5HwMU8YN4OKL@SMW015318>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <ayFb5HwMU8YN4OKL@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX9dHHJYulZC3t
 4GkitdApm+5aWswya7LHrC+NHzPgSeowcpMaYBKo+x3O+FPcXxKcnS0NqEZggKTYRmP289p1zg5
 shJQyiTR+t/S9ImIS74zNop/3isB3bE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX0cSY8WzEqSkH
 W91OHFRoefDxuHM10PC8uyg8/agvBVDKWoYVaZxPX2EXzE0Zx0bwchZCFK4Wjs1AaPQtGZP+HI5
 i9Pr668zW9dQL6SRzyjv9r1jBIeq5RUUd2LgYZv9EFSQ+y4CqOOMUSQC0W/I0n8ayyhGPVncdg9
 qigSy/10TNva+6rXJMthrdnnhy84woe3zvFA/LajPKaQ1uO+0cDQBPBJtMi0Fn7qzb8/xiJg8LP
 yBofk/nylL2AaZOIrZaf8zyWxJG/ZTzGLl1M5Clr73fDq/TzAB7732M4osrQREHWdBMFpfWCQD0
 pVl7nzXBRg3nQmouYPD+9rqdgIGkqp+0M8q/zaBLZ0uMTp6UsnLpgln4hWhFOetYkA+I4RjiZiq
 ZiAJ/UiOGFkgZyxpH/o7Agdfd59JempmYw0E3UQ7pQ0iVwQaNLtqrHQw8ZINUGeL7rS7fY2fspV
 NCrqzocJEPl3/5larTA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e6cb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=AtscxtZc88r5OfEIw9oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: r_db5j9TgSa73eTo1bSmKxK33Va_TaR9
X-Proofpoint-GUID: r_db5j9TgSa73eTo1bSmKxK33Va_TaR9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 11:25 PM, Frank Li wrote:
> On Tue, Dec 15, 2026 at 09:01:19AM +0800, Wenjia Zhang wrote:
>> The first issue_pending() call initializes a BAM pipe before advertising
>> its descriptors. Crypto6 needs pipe initialization before peripheral
>> configuration, while data descriptors must only be advertised after that
>> configuration. A client cannot satisfy both requirements through
>> issue_pending() alone.
> there are submit(),  prep_sg() should just do software descriptor work.
>
> you should do,  prep_sg(), config(), submit()  Or
> config(), prep_sg(), submit() for difference purpose.
>
> Frank

|Thanks. I agree that preparation should remain software-only. The v4 
candidate keeps prep_slave_sg() free of hardware initialization. QCE 
already calls dmaengine_submit() after preparing its descriptors. In 
BAM, submission queues the descriptor; it does not enable the pipe. 
Without the early configuration, the first hardware initialization 
occurs in bam_start_dma(), called from issue_pending(). Moving 
submission alone therefore does not provide an enabled pipe before QCE 
configuration. For the Crypto6 path, the sequence we need is: enable the 
BAM pipe -> configure QCE -> issue the BAM data event The candidate 
performs the optional idle-pipe setup through dmaengine_slave_config() 
during powered probe. Each request then prepares and submits its 
descriptors, configures QCE, and calls issue_pending(). The early setup 
does not advertise data or move MMIO into preparation. Thanks, Wenjia|

>> Add an optional peripheral configuration that initializes an allocated,
>> idle pipe without advertising data. Require sleepable context, validate
>> the requested direction and reject busy or incompatible pipe state. Take
>> the runtime PM reference outside the channel spinlock and release it
>> after configuration. Consume the optional configuration synchronously
>> rather than retaining the caller's storage.
>>
>> Clients that do not request early initialization retain the existing
>> behavior. The following QCE change uses this option for Crypto6.
>>
>> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
>>
>> ---
>> Changes in v3:
>> - Add BAM readback and publication-consistent direction validation;
>>    preserve ordinary slave parameters.
>> ---
>>   drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
>>   include/linux/dma/qcom_bam_dma.h |  12 +++++
>>   2 files changed, 102 insertions(+), 21 deletions(-)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -394,6 +394,8 @@ struct bam_chan {
>>   	unsigned short head;		/* start of active descriptor entries */
>>   	unsigned short tail;		/* end of active descriptor entries */
>>
>> +	bool config_initialized;		/* direction fixed by slave config */
>> +	enum dma_transfer_direction config_direction;
>>   	unsigned int initialized;	/* is the channel hw initialized? */
>>   	unsigned int paused;		/* is the channel paused? */
>>   	unsigned int reconfigure;	/* new slave config? */
>> @@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
>>   		val |= P_DIRECTION;
>>
>>   	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
>> +	/* Complete pipe enable before the client programs another device. */
>> +	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
>>
>>   	bchan->initialized = 1;
>>
>> @@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>>   		bam_reset_channel(bchan);
>>   		bchan->fifo_size = BAM_FIFO_SIZE;
>> +		bchan->config_initialized = false;
>>   	}
>>
>>   	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
>> @@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	pm_runtime_put_autosuspend(bdev->dev);
>>   }
>>
>> +static int bam_configure_channel(struct bam_chan *bchan,
>> +				 struct dma_slave_config *cfg,
>> +				 const struct bam_fifo_config *fifo)
>> +{
>> +	unsigned int size = fifo && fifo->desc_fifo_size ?
>> +			    fifo->desc_fifo_size : bchan->fifo_size;
>> +	bool initialize = fifo && fifo->initialize;
>> +
>> +	lockdep_assert_held(&bchan->vc.lock);
>> +
>> +	if (size != bchan->fifo_size &&
>> +	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> +	     !list_empty(&bchan->vc.desc_issued) ||
>> +	     !list_empty(&bchan->vc.desc_submitted)))
>> +		return -EBUSY;
>> +	if (initialize) {
>> +		if (!bchan->fifo_virt)
>> +			return -ENXIO;
>> +		if (bchan->paused || bchan->head != bchan->tail ||
>> +		    !list_empty(&bchan->desc_list) ||
>> +		    !list_empty(&bchan->vc.desc_allocated) ||
>> +		    !list_empty(&bchan->vc.desc_issued) ||
>> +		    !list_empty(&bchan->vc.desc_submitted))
>> +			return -EBUSY;
>> +		if (bchan->initialized &&
>> +		    (!bchan->config_initialized ||
>> +		     bchan->config_direction != fifo->direction))
>> +			return -EBUSY;
>> +	}
>> +
>> +	/* FIFO and initialization requests do not replace slave parameters. */
>> +	if (!fifo) {
>> +		memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> +		bchan->reconfigure = 1;
>> +	}
>> +	bchan->fifo_size = size;
>> +	if (initialize) {
>> +		if (!bchan->initialized)
>> +			bam_chan_init_hw(bchan, fifo->direction);
>> +		bchan->config_direction = fifo->direction;
>> +		bchan->config_initialized = true;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   /**
>>    * bam_slave_config - set slave configuration for channel
>>    * @chan: dma channel
>>    * @cfg: slave configuration
>>    *
>> - * Sets slave configuration for channel
>> - *
>> + * An optional peripheral configuration can initialize an idle pipe before
>> + * the peripheral is programmed. No descriptor is advertised to hardware.
>>    */
>>   static int bam_slave_config(struct dma_chan *chan,
>>   			    struct dma_slave_config *cfg)
>>   {
>>   	const struct bam_fifo_config *fifo = cfg->peripheral_config;
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>> -	unsigned int fifo_size;
>> +	bool initialize;
>> +	int ret;
>>
>>   	if (fifo && cfg->peripheral_size != sizeof(*fifo))
>>   		return -EINVAL;
>> +	initialize = fifo && fifo->initialize;
>>   	if (fifo && fifo->desc_fifo_size &&
>>   	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
>>   		return -EINVAL;
>> +	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
>> +	    fifo->direction != DMA_DEV_TO_MEM)
>> +		return -EINVAL;
>>
>> -	guard(spinlock_irqsave)(&bchan->vc.lock);
>> -
>> -	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
>> -		    bchan->fifo_size;
>> -	if (fifo_size != bchan->fifo_size &&
>> -	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> -	     !list_empty(&bchan->vc.desc_issued) ||
>> -	     !list_empty(&bchan->vc.desc_submitted)))
>> -		return -EBUSY;
>> -
>> -	memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> -	/* Do not retain the caller's peripheral configuration storage. */
>> -	bchan->slave.peripheral_config = NULL;
>> -	bchan->slave.peripheral_size = 0;
>> -	bchan->fifo_size = fifo_size;
>> -	bchan->reconfigure = 1;
>> +	if (initialize) {
>> +		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
>> +		if (ret < 0)
>> +			return ret;
>> +	}
>> +	{
>> +		guard(spinlock_irqsave)(&bchan->vc.lock);
>> +		ret = bam_configure_channel(bchan, cfg, fifo);
>> +	}
>> +	if (initialize) {
>> +		pm_runtime_mark_last_busy(bchan->bdev->dev);
>> +		pm_runtime_put_autosuspend(bchan->bdev->dev);
>> +	}
>>
>> -	return 0;
>> +	return ret;
>>   }
>>
>>   /**
>> @@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>>   	struct bam_device *bdev = bchan->bdev;
>>   	struct bam_async_desc *async_desc;
>> +	struct dma_async_tx_descriptor *tx;
>>   	struct scatterlist *sg;
>>   	u32 i;
>>   	struct bam_desc_hw *desc;
>> @@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   		} while (remainder > 0);
>>   	}
>>
>> -	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	/*
>> +	 * Once published, desc_allocated prevents an idle initialization.
>> +	 * Recheck under the same lock to catch configuration before publish.
>> +	 */
>> +	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>> +		if (bchan->config_initialized &&
>> +		    direction != bchan->config_direction) {
>> +			list_del(&async_desc->vd.node);
>> +			tx = NULL;
>> +		}
>> +	}
>> +	if (!tx)
>> +		kfree(async_desc);
>> +
>> +	return tx;
>>   }
>>
>>   /**
>> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
>> index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
>> --- a/include/linux/dma/qcom_bam_dma.h
>> +++ b/include/linux/dma/qcom_bam_dma.h
>> @@ -6,6 +6,8 @@
>>   #ifndef _QCOM_BAM_DMA_H
>>   #define _QCOM_BAM_DMA_H
>>
>> +#include <linux/dmaengine.h>
>> +
>>   #include <asm/byteorder.h>
>>
>>   /*
>> @@ -41,12 +43,22 @@ enum bam_command_type {
>>    * struct bam_fifo_config - Per-channel descriptor FIFO configuration
>>    * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
>>    *                 current size. Configure before initializing the channel.
>> + * @initialize: enable an idle pipe during configuration, without a data event
>> + * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
>> + *             DMA_DEV_TO_MEM
>> + *
>> + * Early initialization requires an allocated, idle channel and sleepable
>> + * context. Reconfiguring a pipe for another direction requires releasing it.
>>    *
>>    * Pass through dma_slave_config.peripheral_config with peripheral_size set
>>    * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
>> + * This peripheral-only configuration preserves ordinary slave parameters;
>> + * configure those separately without peripheral_config.
>>    */
>>   struct bam_fifo_config {
>>   	u32 desc_fifo_size;
>> +	bool initialize;
>> +	enum dma_transfer_direction direction;
>>   };
>>
>>   /*
>>
>> --
>> 2.43.0
>>
