Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256370;
	b=Af5/MCHFgABaDOOgH0xfYpgS5ZBVqHtbc/dhq/IgVhHonxzCJum+RhR9ncHwyf3dKj3c
	 sT2eq8Q5gCq7vP8t79sOo3DDg510Ii4YaZwVF7c3h53owe2DNa+BzAgxrOlcOFPHJKgSu
	 xyUtIBNPDi9FeMTmKasXDqOeuA0porgx1cyxqYTKaQY2WejleHRHjMZfPapp3yHBjTRRF
	 BXfuN9hqpHxEo2Q7WO2ztFuJ4Sbeft+aGwrG9mzNzouib5cX2/OKgwVaPcOnwC9azN/6b
	 SOi8zu491c5F6QPJTfdWfJT8WT+BqrhgqoLLaMfpabka+OBKxrxESkwa5mY/hQn5l/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
	b=G56AJUyoTSneL7ox/zVIHrPS+MNN1f3W96uz3AvrYIU39qQGhSDY6izu6gicRkw8I8w6
	 ZgR9ZQ68igZ7BYC7DHXEckMdVt+BeMRXlaSkSemWKWBDfVvWajSVILPqSu5LSrPwjs6qg
	 IIZOwfRbQBWDitbqCcZ4ZjXLRb4PKSPQvFW5x5v1IiHbu7gs0vWVYSzOQvgKhjtRCfnWe
	 xq5kI+Doh32pi9KIKIqUQwLswJk3ys4BDm3F/q7MQ+Q241hcth+IEBMhcr9d2Fujy+eAR
	 fL6mhdjjMzUmQJjjE9MfHU0vYKc6CBoHLjirJ7PQsiKLtSiPQ1wMFnXKEJckQ7PEiog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hStwf8k5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2zowpQh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3BD606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hStwf8k5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2zowpQh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvpj962913
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=; b=hStwf8k5w8bQixla
	J8AmySUK03xU3y9oLuJXapFIsQtj+cFc7Ei+jrOLnfzb5h3OTtDYAHkbL2/15+Ei
	zKV/7FRg4ZoSYz01ffE3pQegcIrBxgLqn/jaX8ctLxv4xujaEFYNPCB3Us6SKCcw
	ObC/FsdUdkevkNuH56mxl942Ay+qY9lViBnbATy3UchaQ4FVuEx0q1pMjUEOphS9
	96r9znJFXo0rZ7DoYNriUogFmnBEehaB6y4AUq5V+1mG5DCEGCdVPE5U4ccyr3SO
	CxxurA4oTvXX90WuYMggKrrLaRTHMRK9CG+pWVD+siLi9uO0lIDD8z8Styr78vsI
	mYEJqQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjf68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:52:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9109379so3721014eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797256361; x=1797861161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
        b=f2zowpQhLV9wh+o+McT8PfFUNbOcm1RKoPklBv42bdTe55TJIUB4n7A5GwmjbqIprE
         zGl3Edd0heZEiVuBKKhpUBzl8lF09wmhqQmVI45AZOayaEdBk28Ruw/wtW0d9WmNh1Qz
         TGS2B2v3tMVSmuOBS71mmURYQaKa3kCrQRLApJW7jolIfqleSkwubIcIJhlw4TYHQnXt
         YyVwZStgDM1W47BS4LZkFv8sqqUkDTaRZOH2ZzP9E8mMMNYfaT8DuI7Jxpa3NQI9wyd+
         ll9Vjb/oeCH5efwayTbHvp9bQsvJhm+T0DZHKjmqO6lmp9hFH/P9w+x9Komi2mFln0sw
         CnOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256361; x=1797861161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjZtR+9sCNkZ+53OjNOvtBh+IzieyyxcvmBW3dOXWm8=;
        b=Evs/mMcZI2XANlipEK9h8Xo7ZqEyWbGeeJ2nhLMgFLFeR1cRzB1DV5pp3bilFW58mk
         n6SCi05+FnfDEHsUYEP5mkKrIKKT8Ys/Tw1hmxKSNiZ4YYNgu+1js8WPlGFxEB8WKisj
         N4KzJmxAzx85nNsHVguqKHe/4A0IqV4kXznbIQfr/uZcemogWsFc/+0PyBZwrBt0y06j
         E857jiyR6dchuqJsEE8nLu7ay6tvGrNw4CPxNQFV0Om8A3WX9rMt5dQf25l0glDflgEd
         b7PqtnwvOG30qJNW4bsb2etWi5c49+Gon9rZ8PMdaJSJVAYJYtANKRRW2Vrwk+35/H0H
         HZQA==
X-Forwarded-Encrypted: i=1; AL+hErGNhvwltG8cUG0DOvCoQaIp9doWInRuOcP40GtXDcNrTDmNKW9sURN/+LAh5C7Jp/Z5MMAzQhGNTY/7l19U@vger.kernel.org
X-Gm-Message-State: AB4q+uHfrIW4I1/sb8vwdyvHly+cNt1FGfLNtRBZKn8qCihJ9EInZzku
	4Y5MOsxKreiCEQXddy4JH2Z7d3625nuVUoiGXtjppJl9qlleNlQ3JUEYE1+s28UyXj7JoJWtD41
	CbtkFIREuNlWz0aJlBkv+DtJ7PyppcTNvZP/Yj22pH5MPZobZ7HR7VJYp6il0SPpXGVdi
X-Gm-Gg: AZFdTZe5sLxKPhXF7MM48SHKXu1h5uWpK2pB0UTDgUJfSBdl+Tr98zBinUf+t4uHfkR
	RxAbHxDc6NNrmikzzIG2Jj66kOVk+aUOxPzSuMX6Lc/mNB14g7XWIx7syrPVX7ey9h2T88sXmtA
	0ZUSHOQelKAsLzBHbJYhFNKVE4E0RucttUOjbHXiKq+mBiJm75dUOTRrxf8jyIP2l8DA+rg5hS/
	JuG+PeckvC1zqY5PlfTQ1mgrzv05kkhdYXPxkFejK0LCVtjhsrp9yRIS8ZGYmplQSEXXFHjD3rP
	8adqWCp+YkL4ga1BA5SE8HwufCIycry1f7wuyQi46SD18H0JX7CjQvTB6cYylUA7tQcsJ5KPPaY
	VTteIMsZDJn5vUTfBSPaLhnDQ06kb4ylvbX7kYUbWoONcHDU0vMo5bh3wkwepAkVUFXfkvjB764
	fA
X-Received: by 2002:a05:7300:4305:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389fc912bbemr7457444eec.11.1797256361273;
        Mon, 14 Dec 2026 05:52:41 -0800 (PST)
X-Received: by 2002:a05:7300:4305:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389fc912bbemr7457419eec.11.1797256360736;
        Mon, 14 Dec 2026 05:52:40 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm28020649eec.0.2026.12.14.05.52.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:52:40 -0800 (PST)
Message-ID: <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 05:52:38 -0800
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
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
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXzHcXHSaTJjWY
 Y4ps8hP/qZQHVxSdU+F20OTjleInHKYhzNZneI7HEsFwz74tMsC294x9MVrDpnOeTsDhJuvRUaO
 iO6iHSOXjGIL3oYkQiN/4y5kg/p7LCs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXzLxI6EZGAHRf
 KVRbl+fMBRJ/kKsUraKlUA4EZ5TPZCtsn3WgL30owmWPwyjxjf54sScj7zxwJrP3a6BfKE6R4Xe
 xz4ikjR23VX8Ofan00jCglf8Ht3PamuNrJzCsY9n4khcMXFvuG88mSSoXP4CTJOt6BKcnI4/gbe
 7qgJs/wUGyTE9wkQsO8EfRFCQ0kuosfk+hg7Wjp+QmSBwO2HtvWruqYHkSg+WAhumHX5FRWaLwB
 NXI82LyUh3jw7LcS/lxrMkYGG40rENee1Mjm3A/IVjhBtPm4BT5QOlFO8hViGA7Uu7yP2d1BvOr
 MmIfu5bydAjvrYTMnsLHJZyHxoR9xYcjUod+fbzR0uaHQkuB6RwJ7TZ0Ur9MUR1qvP6s0OtoxX7
 58CMij5uNq9QMTEgYEmHKcCvxZaTa1AsO5vJ/Zz3+UiM3R4lxsSkP7vox8xs2/8DgH5WW2y9YaH
 UlI6xxYRGRM4cO8xobg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1ff4aa cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=swfMZrLO7I5t4-b4YYIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: m-tnK6oV2m-aN8SmaRwP9lImeVLiMvYc
X-Proofpoint-GUID: m-tnK6oV2m-aN8SmaRwP9lImeVLiMvYc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140055

Hi Loic,

On 12/11/2026 6:16 AM, Loic Poulain wrote:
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
>   drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
>   static void cci_remove(struct platform_device *pdev)
>   {
>   	struct cci *cci = platform_get_drvdata(pdev);
> -	int i;
> +	int i, ret;
> +
> +	/* Ensure the device is clocked before issuing the halt requests */
> +	ret = pm_runtime_get_sync(cci->dev);
Just to understand the history here, was this path never functional, or
were we simply relying on the autosuspend delay keeping the controller
powered until cci_halt() wrote CCI_HALT_REQ?

The commit message describes the outcome as a halt timeout, but on some
Qualcomm SoCs an unclocked register access raises a NoC error rather
than being silently dropped, which can bring the system down. Did you
observe only the "CCI halt timeout" message on unbind, or also a NOC
error/crash?
>   
>   	for (i = 0; i < cci->data->num_masters; i++) {
>   		if (cci->master[i].cci) {
>   			i2c_del_adapter(&cci->master[i].adap);
> -			cci_halt(cci, i);
> +			if (ret >= 0)
> +				cci_halt(cci, i);
>   		}
>   	}
> +
> +	pm_runtime_put_sync(cci->dev);
>   }
>   
>   static const struct cci_data cci_v1_data = {
> 
Thanks,
Vijay.
