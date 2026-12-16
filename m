Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454702;
	b=T//y/hp0VjQ0Wi88CWFTc+elipPtFiewjZbJhiVgyaGQOK49lYGX4tH0BZ/a9M03Iyhp
	 uuPWX/hN/FlJuW/mNI4of9h9unJO9nuKucs3gUsR69Q1KkR4rj1POfECcP9SKvsGsr5PH
	 ogoaTGseiY1fOG880Qb4NfO5uXHi1SbrbvtSar0P4XAyt4Qd4DCb/WPqVDZos17bMNt4c
	 QgJaRCZ+gNURTurKXcTTgG/yU+Go8EQ9G1uO4+mkb+FZ+rq0MKutD7HOVPHDJ2F1s9O+M
	 urk5ipLj5aeHh9Ac8vUF+Us1c7fBDGfLAftCR9kO2BrjP+pqleAGgu0sNgJYdhHcn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
	b=4SjZLjiosjqmifkKqe59NvRdV0t9oke+31kpDlexRjib8W7Hz4+yoNMsBpBx5HTzMN1K
	 ecR+f/FB3UW8SZVawywt6yZD2eruECM38o+AdpUDitIPkgd1SYCNgrn4fwbmY/bBJtQGh
	 I//hne1iwGFpIhVcGpbSw5A0uUY0bsVHglKw3lk7pdG5chSgquXm01yYo4CxCWYoUwxvK
	 tgTuiGalqUhQqwPvc9uXwccPh0JxCn0+NTkxyEyfgFyOZOhS6Kqxn4mjqe/OJi6qNOZYu
	 WHjutmecfdNF+S6tI2ilxHkyps6pYJPC2JCL7753i7YlLo5XZLZwP5x7ImSxBsadXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB48606AD20
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 20:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB48606AD20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso82211fa.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797454700; x=1798059500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=yCzfYm7XanOiJPKBfQnve5GylEmdtyLPjheML4/BVZpJnfgkZTNVqpI1HoD5xNt5Yh
         rykoXRIJKb+6YdDXHTCMwMJ+lV9jDT7rERfgPSQFVTAMC3WWjoITgzReMAZxdmN+CfwV
         jRLnhHvNPxtxyXCNmYV93fvG2PAVEVjvs33BrD8IDde7czIMLGrUDWWuE5e4GqddXKpi
         WbOwaSFxxHJpZYJglO+2A3CHX93h4lAi/0ZkwAGx+Rh0STd6WUjMro/dYQ/AerOyWAXQ
         P4gx7e8PHZZA9jjBCFmOdnEBYd1xOVpGoFDfVgvHWSTWb/yS9oss8OTVi+tOwvLjP6w/
         cq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454700; x=1798059500;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=juRVk9LP60YYN5hrNS83CKCH7Jq1tjBmhdvfspchgFhKI+uzVm2T7GwoJoZgmqyQhT
         XtuM1JDAaF0jmrb8Pphxwhr/GSTxD2PaKlrNHyuqLoaOyyOBBuq7bdl9JHxYO3IoXM/I
         XF5TWia59Y0o7EBmCvM95HrnNHfl1+LSARcowT3DY2A4dbYOZlgcOS2Zot8RulrrXCOo
         OyUJPU6oaNt4Z+LVXe2pzEhJ6RtJjaOLQnXspGkAZb8CN0ybdk+0OFQwgNIfdgrozGR4
         ctnLc2Q2rENHiDpVIv3YUFRtrEwvCtecrFzDIZ9tggXeOc3JYyN69Pz+8EAaYOJUpENj
         CVfw==
X-Forwarded-Encrypted: i=1; AL+hErEMD4mKsp1zRsxCrDLao4uyz2BPRy4asVz78wm+BR7CQVxZSKlD7Lbx0b0xb28Y78P5O9JmF4+zNomteu5F@vger.kernel.org
X-Gm-Message-State: AB4q+uEeruWm1uftno1259wMDPJ4yKNyPKtvJd3U7hzc8A5ab0cuTe4U
	Zps6cp8bL1q8rd4yHHMLYsa4HCqoNF8JruzB/1HIoxKveIdkhDPLaQlIhF2of3PW2w4=
X-Gm-Gg: AZFdTZfCG6RNVW+8BRC99a2uNFQfHHWgSwvoVN0htLG+6ahzNY6LC7Q3eW3o/+KvgZV
	YsCvKg+dlCD41mec7N/ncCzQTgqCHeryrabq4XGeIFrFxE/h0nyu6MAIHvzL3Dvand+IaWNy8cm
	c3II/u2Bo6+eXCySpB8YNVY5yStJqURFHbgJwx5fwChJwkcTQ8ibhXLs5QvHzuQbgsqW3qG2qKU
	vGSsKppTfCFL3NFfMsRWFzkQeugLS/WCMu/Sdjdl4daAcWRQ1LYxbmKQC3VTeCbh6Tm1HoqW6bY
	KnKK6z646FOSoH1zYssKzsoowYNMcisMgdKypPSQXLbtlkt3dkn93t0Aj4NN7jGvwhhnkcjdCkK
	0KJ9qvpe1QTGAMTXUP7TABMOT3tpPJ4b03u6i4xcAdUAmm8QlZW83JwNWNuzb/kKpBh2wKSnCP6
	DPX13BYuZ8QXxCcOsG82bXYBt9K6IRwKo1kKFoBjGCyR+DQC4OlBaLJe8NXyrhs1oF0IeOqs8Iu
	mOtEjMgQmu3xTdZKUsxpaNkOwVyXERy9HIPC+8L2b80K7LDdh/G0Jz5wCsQGXjBGnnBFY1NTEqb
	+r9Vh9SFkBtgGgwxImMK2ihC8SIXKV/2nh3ZMyvqx5L1IYTqQMhaky2G0V11paOlnFo3JdSXlde
	C9nqknTpsUqsteo/kJYCDCaUQKPgp
X-Received: by 2002:a05:6512:2216:b0:5c3:9015:7726 with SMTP id 2adb3069b0e04-5c54bca420dmr1331918e87.1.1797454699671;
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1402681e87.35.2026.12.16.12.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Message-ID: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
Date: Wed, 16 Dec 2026 22:58:10 +0200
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Todor Tomov <todor.too@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 16:16, Loic Poulain wrote:
>  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo and must not fall through the clk
> disabling.
> 
> With CONFIG_PM=n there is no such cleanup, as
> devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
> on for the lifetime of the device, so the error path still has to disable
> them itself.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
>   		if (cci->master[i].cci)
>   			i2c_del_adapter(&cci->master[i].adap);
>   	}
> +
> +	/*
> +	 * Runtime PM owns the clocks from here on and releases them from its
> +	 * devres cleanup, unless runtime PM is not built in.
> +	 */
> +	if (IS_ENABLED(CONFIG_PM))
> +		return ret;
> +
>   disable_clocks:
>   	cci_disable_clocks(cci);
>   
> 

This change has a conflict with the other change:
* https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com/

What is important, it is not just another merge conflict, under the regular
CONFIG_PM=y situation devm_free_irq() from v9 1/7 above will be skipped, and
unlikely this has been intended.

I'd recommend to join two changesets into one to exclude the resulting new error
coming from two fixes.

-- 
Best wishes,
Vladimir
