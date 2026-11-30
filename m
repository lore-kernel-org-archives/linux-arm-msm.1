Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042462;
	b=kut1m+KS/as5c8q4PrGhVMPaeEBrx2wSPOkb2cZh3b4cPmXH7zNfd7nJBpsbiIz3tu51
	 0L5nw6J9mRY061sHTEFbNPC9gnN/r2Q7z7LVGZ6NVkrO9OLq5HKFXDn3fGlW2MOTTuCK6
	 HeTuFE/mwruFRmveoCpZ/DD1c5KuB4MvVcbSaPOWoFhzcleArYUtz3+IzbN4+1gms86AY
	 32zA9uljdUQpHCva9LKZxCfAEEX1e5e5epsUHJqGJ8or83a3WKUFZooOOhaBdXm96bKq8
	 3bDcT3vUHe8ZapU7LnirBqpr4LA/YoI3ulte1wjEdKXGRtiZZhY+vCSEkVRhR7LymdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
	b=os95P2fuSBE0qkHjB9Y4HxjHY/5zS4DHV5W7VpPDW6ZCMIbW+G73RmrygQeul1UJ5dcI
	 zAtJ8at1YLQ6fZ/B1vKWqkyvKY9vuYnijkMSWIJ+Ra6slOm8duXY5/5Zo7hd7hB17uDUt
	 iz7baTljHFT+vr7A2QvcxdPlhVD64L4Rnjg+TqBFdhxyHd+G7yPmtRzMwFt8mbUhL6RO3
	 rWFAa+ofbg64wyuYnLithvvUCJGutMYd194OlwMIz2pairbcBBRGblt3twVHHwJ4EpJF5
	 4tZvASgtVq7vZ3w2Xco7qno+prb2icAR+ZFyZNvyK/apHDX0SSo6W28nNDUImybwfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XmTO4/Gu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFD2606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFD2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmTO4/Gu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YSmADzzy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvV2576154
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=; b=XmTO4/Guta1u1bc7
	QCWVBrA4Z64htft2OfoRSffWa8CaCkfBIYPjC0hAEHWPX84QecsPTrHSYD1550EO
	XNMfbp0lHunk1MARyZ+ObyfX4J6vlPJ0dy3HPg/clq96GscMfzYd0z/7MBdFvSgP
	Ma36yLUbW/AkxI6FMbESanQLP9LImOyz7uVqTZ0s9VIVWEkRoxq21P7gzXr4N2g+
	PmDO041GCiUhOlVlbSFNApYTaPSHf+Kv26ATky1aQbOxSUjs0/vvy5GJkqlJcLzH
	z/2GEwY9x9+FomQkVdwW8d545+X4+6cnmvr8VzShvJsrPaYqilD0NF6PedBRWZa7
	ld+lMQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh90a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:41:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so24263751cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042460; x=1796647260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=YSmADzzy7X3vijiQA4r4wCOt7e0ZiEQW/kVKQRDKRiPT+p1vo0hqOf14WgvrEGRKoW
         GhaWjaCm7FsxYIeMHPxyDQo4iYLO/czzYWCxmk/7zht9bU6TsF0/dmKz2157fzCz0p95
         COEdWTFYowoy19Wog5mNmWXPjmWTDCSyAE794PQQwkH4Z/dfu3hbrp0SmtJtWYQeeS9L
         rwchWDO4lLd1ksl7jS5ht0zUIN7n9KUeLNiU5VNshyclt60VCHvcmgh5XUqju9jbSJ4J
         v+MHdIhJZ5nYtofI6N5Xgz6fhGHDGyBu2JLwrTXQXjht5ifSJdGr/iiTw2mYuRTdhHLQ
         2ORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042460; x=1796647260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVQEFHRpr2rCdBV6w/xJPRpN1m2NvjgCO3uoJYf1Ddo=;
        b=qQYgBkGvFUtDejFwsk1CBeY7BMXdJanhNiX4URKLWKhLmrK/L/X8XQVeioNSVwfoYN
         M8m4lWQZmp4HmQQH8udMLXAPpPWCnrizmj0z/KrRJM104P2HNWig/kcotKGkb2ahJlT/
         tBEuoT1qB6DeEHkdxwFr/4gVLb1zOKnyCJgVQ8u3KINdGWb16uqHERJkYkuP8aEI3+Ln
         7+tLSkUo2ZM98ZubmKEEdHoS4fHrnTMyP8U8E/hgHkfzOeXnl12dmBWSQaY3P0F5/hEm
         RbCQebRkOTtNwuyilN9ZR0qpDdsor/Cb+eZdZ3VA2B/hAHkhEFE1LM/kBdNhdVRzB1Jq
         xcMw==
X-Forwarded-Encrypted: i=1; AL+hErGFsvB2zYJsCfk18Hg1waeziQDt8WfBkMoFNFd9C3tlYsJ1J6mTKI5cp3LMPovWxyOw6jCxOWbsHy3UTOth@vger.kernel.org
X-Gm-Message-State: APuU4Z9RVqrvYCGHCb13KmggutyQXJd3IxHbWHMlMNeSe8ykKPzciPUE
	dh+WsA4m6XRtse4u7AzwY9gdbZXPNszGYyV15965w6Iuko/OAT9HIfxedoYn/gVAf6SJgD4hRue
	5UeIE4zXtxX7l4GoDU/NfOIDkaB70m2GVtH4a8QJ7zT+tjbUxRiUP3U9DjXZFENcljFhi
X-Gm-Gg: AZFdTZeBOzSZG5NM806rQDIESMXiyDa9qJ3pLidYlTWoZaoJJBZBAS8t903VJARA+WY
	UIK96+lhrLeWcJRLPUZLPzkqohZr/mWWFtYXBRAnlcWHXWRJ1eA3yYlZRrsc9s+QTZ/06pyXI2Y
	gfICBPAiS/dNCPmVtx7K+6P1fzqsBzIy5Bc/2v362bEui/qjdqFxGBSlGHSXVHfj4d/VMKeP9Iq
	FYhf3MxUHyN5j+rL4Lx0mq1M2LcKFcGtYC+sp628GufMeHr8rjaJF+8D5vrAivt9t9bEfg8zmn2
	lSIMzMIltbMLO88bj8qD9nkKHIMWe3KrNDYTjXH6QgFiOMm/iZ5xp/JZZ6gsDgFHr6liAB4pAIi
	pE1tv0mwuYLQHdKzSDRV2UsdzkkYSnjgvF1W9C1dJOIw+FR/fM36MTCxbMWId/GtEMLYw12o=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665308391cf.5.1796042460199;
        Mon, 30 Nov 2026 04:41:00 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr665307981cf.5.1796042459720;
        Mon, 30 Nov 2026 04:40:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd07b242sm8076534e87.79.2026.11.30.04.40.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:40:58 -0800 (PST)
Message-ID: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:56 +0100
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
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXxK9I9V64I4jn
 Rq/nfJf7R2/Jaki5jI137sfrJc+RvYmCfxJnLJunX7di9n81/xe8+DSdhQT6xydW1xG8qCO40fC
 wy/3ho+Sk2stND2KfCqsL0cqhgpnjzbCR7Na5n4Ep69/0Sc/57+Z4nqX3Lav4hsh7m3wbTntPuf
 G/ksagPeuzs0odh1yYAKeAmHHIIvztu6fJaDOcgod0VY/ErvFPwRmPGJL7+6zRtvkKYHfDVVcm2
 L5M+IMZm5AHo4DIIGnQKa73qgM1sXVBYZ/Tqk2vTjAGRSnA9siNvl59SEYQUMT/+UEaYyrDbZok
 RABjdRVtUAaDDfZ8AbonNE83x0Q08y/X7SOwKlYIwnDLP8a7RTt8HruNzyFCIKGI3Wo+KJhD1Xp
 xPWvh6XIZWtvzSgVcvWpGq2SuxT9ef92yNc/zdggDg3KiR0WB3bs0RpO1f8ENwtomaWydVhLfEc
 DOdW5tch6EwfQ7lUn/Q==
X-Proofpoint-ORIG-GUID: 0u5-q5fS6XJFmm-HqIYtKFLzDcsB2bgM
X-Proofpoint-GUID: 0u5-q5fS6XJFmm-HqIYtKFLzDcsB2bgM
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6edd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qs5JWBi5AS5GbOw7t0EA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX97c1hNMQrBzo
 ar3/D7hGIszd4gi8XyvWM7oQbD/GqOLZl4dbPZHR1abl1fIRazMVNZGuEG1maqN9CJevbMX3XxL
 IEp4fVE1Ngdiv5zZO3lMeuLkAwp9qh8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
> __device_release_driver() drops the runtime PM reference it holds for the
> device before calling into the driver's remove() callback, so by the time
> cci_remove() runs the controller may already be runtime suspended with
> the CCI clocks gated. cci_halt() then does an unclocked write to
> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> 
> Resume the device for the teardown and drop the reference once it is
> done, skipping the halt altogether if the device cannot be resumed.
> 
> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>  static void cci_remove(struct platform_device *pdev)
>  {
>  	struct cci *cci = platform_get_drvdata(pdev);
> -	int i;
> +	int i, ret;
> +
> +	/* Ensure the device is clocked before issuing the halt requests */
> +	ret = pm_runtime_get_sync(cci->dev);

You may want to call resume_and_get() instead to make sure the
device is accessible and bail out if it can't be. If you want to
be hyper-modern, there's even cleanup.h macros for runpm now

Konrad
>  
>  	for (i = 0; i < cci->data->num_masters; i++) {
>  		if (cci->master[i].cci) {
>  			i2c_del_adapter(&cci->master[i].adap);
> -			cci_halt(cci, i);
> +			if (ret >= 0)
> +				cci_halt(cci, i);
>  		}
>  	}
> +
> +	pm_runtime_put_sync(cci->dev);
>  }
>  
>  static const struct cci_data cci_v1_data = {
> 
