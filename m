Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493789;
	b=zx2bPYm9pSus7DepeR5YsOW7g3Mfs25L+tRH3ucpzZmZ/k9VZm8/LnpvHyycxQ8k4H0c
	 Gaqy9SssaFkDN5yMGTKlGapFcynoXN7ORya99NTCMjMD3QtlgKRR3MazCuKE4IWt1kxbV
	 uoO0ra5eebMxTQw2/6JFpJR+R0k+pCMhTxNggmJMK3ngAUZuNlV39jYtSy5/wX8GSGpHt
	 bYsHLTjvgAuwLtBhHo7XnQ4q/CJe/v7F16fnD/g8FF3FIG3yQcOB2mA6oAjvfN/IISB+w
	 CiwRiWhYwPuGpIMFncWtDQWZ+H/j7x7O8TlsANvZf6RByahNHCI6idtIXjO5omIBhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
	b=pqDLn4WYxUZCg8jfxs/PRCQK0DTs3sM8bfjG2VftgodtP9beeyoJohSjM7QLd/TRI4Zl
	 Ls6lPvztCQb4x1pQDsAgF2/wqYyHQ2kie+wWKZTK5ZdZOm2Z7DqaLhcudOLyXhQuMQsia
	 wDkTPeOi1H98VFAESwki3ZC9h4vtQJ7hzSgNjy/z7di4CWgJVaSIlI0ONQerUPV3F5jYr
	 pVwlNLI5+19X1Y924dQ3FSunXePzVtI+7vmx+cxi8ywYiKRpZYedu9j+FvbAgj3AyHmgk
	 XE+GWWlTz6I4Z/AsuF+bAvVAg5RG5xZNNM+VrWr/MB2OE1888U2KlHg3tC2VrL9MI4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ACC606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ACC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsbHA2Ml
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c5581860346
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=; b=lnmlsXrYElaebmhO
	4h9ntSpcJ8Mp7ZSD/V8/eVyt66VdW8DWI1WjthW0H75GFb21Vy/td17DlMga21YB
	83e1eoou22eC6LNxXI7YuVczuZQIsn9mmSlNXryTUxVM3zWxNN8Lk7aJYUolxCn5
	jZhU1PHZPQ5nBhQJAIb7Eytgp4+wNWlkVbhMXpCkurgxA+wksiVkLqdaEdicAd+5
	TG8tIBE2Rws5YUYYR7c54PZ3WchBnA+jwcjdSKCF6Mb7qANNoCtWFaTJFyxFX07f
	x6qR8a3R4qjQxOezJwRCpxJIXe80ebJD2deBamf1R2HO7zEOby1n6UE2p6hyKE+G
	xoUGmQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chjmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:49:48 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso489482a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493787; x=1798098587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=JsbHA2MlWeaOp5bFZLhhmQEgpgYNK3c4TUUrB/dnDDBew/wI4tDyPt3xiH6Srv9Ze2
         F7spzMt8kGxS7WJMpu8id7b7uG400ubvaqvjlIyLWl83ujUKmdCXFPUQbpPHkHaHy0d1
         zYIqPqGkkMmTE5+stYTnmNo5ujxo1jVHjBqhfRfCvWl1bJSYhYHq6GHKyk5togaoiybR
         QmK2h2Qz17GO1AZcSTnfwH1a6hLtjaiRkEdEazNFseroXiBPVjvR9lDCSbZLFo5JZph6
         MG/c3N+NDeQLu+5pa5i7kA0mVKU1oLI7/A96GcorefkK6MrWpsX4dAJEr5C8TwSpUL6S
         +Q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493787; x=1798098587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
        b=He+AzloWGDY/NKqOBp0aMD5ou4ukR3MgncRrqUCI8qcslwpWfIgiFt2Q8dub93KOLW
         F0t52WzDRs2dz57ttdmZ4KRWCeHIO4+a4S2tb3JE0iGqF+9ajojiC9hq5WQHk4GKnITx
         ck6Bd9wHaiYpTQFhlIkaauqhQ1J0C4AAmF6NZii3GYRoAFhAKhVuDTPuZMlJ5GYnBk4P
         1zG3O2Vsjq/0+zuwa79jnDGZV43omQ/GbS7cPyLfct5hzsch6g1ZHIadWw2iQi88VwuW
         R9puvPwyFcL3iVDW+r76dWijZo+j0azdqMTxl73aT14Y9AkJ5DmtZBfYKdrJmfNEjidQ
         RtFQ==
X-Forwarded-Encrypted: i=1; AL+hErHTcHseuHM29k9R63MDI82wJlKW3xpFCEWc/PH7LHFb0kHwzS7Q4UvKvD47FUZh4O+MhMahCygUmftosplP@vger.kernel.org
X-Gm-Message-State: AB4q+uFdsc7q0DFRT/1Vz4uk6BNolEgnCuj9eCf8i4e8FgiWI3v1tNmK
	hSPvAAXg+v4TOTrnlV/qf3B64kH77XaJWxEIHm1M1i5SyWt4sACxnhupaM1wZ/0yf78BpxKn6I2
	CSF1uun8TpClAIDZ6HEUZRPX/67F/i4bVV4JJX//tGJGzIAkUzGR/agSk064qoZ2QR9B1
X-Gm-Gg: AZFdTZe2RIfc1P0Oi7LnZnElzACxR8Vb9f7xSlTeGWosEEypZBu1u4B9YXRgfwEe94Q
	EuHhwQHfCoPLdP9eEVdqgLb5R7zJ8X7BTR/9TfJGQwTfE4WileAilL4YlD9OhFHVDVJikEiV8p7
	O7WYk38kmWrQ4uiuF6z3P6kTkQhpLfv6QpJS19ZpRkhwGTvQN1PjAbTbLcQg62VbK5LQHO4xm/a
	EMQMh/S9BxcVLp3u5zd7TGX4AwZlCAFxv1QYKNxbPopA87M1qvl88R6gv1fyHTxVC8coFYVGbN2
	tHjk47z+vFV9SvGkHghcgUiQrNTG0UQf3soZxYLj4EH6EDYtzSjZXv+sVfi077tcGkzyVtamxq9
	bh/lLuyo+8sUOKZIYYNw6SZA8swIXX4XDjPLflv9e5bNRtA45COx4iiTPsRw3mKXXeVLXd3Ghlg
	kk+3kGVZgEBPU1gQn0fHJxUNtLC3BuQHITzMorjJ+alQ8482zfnb40Kw==
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793150a91.52.1797493786754;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id 98e67ed59e1d1-3b9701dee27mr793109a91.52.1797493786263;
        Wed, 16 Dec 2026 23:49:46 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm5375588a91.0.2026.12.16.23.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:49:45 -0800 (PST)
Message-ID: <025c01b0-7b22-4b85-9ea5-57b2c84f2061@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:49:35 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfXzZH7x/sY+iMW
 2mrjVJIicBrbCoCkDWCeYcHjBogzqCLRuM53PlLGt7mZdnF45TMnLOvMJCSMjoSlNq9L9Bj6tsw
 zW3gSk6yP6wvedVg1t+yxiUIQtmOrnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX+s7W5v+Zn4EL
 Rob/2U8OeyVob900RKpIPxXGMJsJD8gsAkpuBfJqLNpWr6iYz6Ueo8bQIUqYaTqlWkl0+etzdxk
 2pmiesJ4SNK1SpgjresAzepE9AfbUEsAb7uzlFtntjQGSyBpw+6c2ydY2LBMrpEQhyPiGfcUq2p
 76RUqZb86f+h9doxyThKzCj4R/DACGd+rT9LFVmK7MG+lij3QTM5b4yv0WjBxu2BL72YpAI7m6w
 KW/UG1K6cOjcg5GvBXJUHeTlkVjvojebQIpwHEOm0s5yfVjZt2nJBtDzmKCmy0sfLbVMD58a2Om
 TIqYU/uQvGXXYgAKXai/v3DsDHjRX85TajyXZKOYkJ6yqldJNvpWBHlKNiix7vnjVYAIBCSu/dZ
 8cA6QS3Wm/C3wIaeS254UQlRAJ7cvt4Myd/5pGQutVfSTEtdp/BEXUO1wgd6QvPGM8zVRpC3st2
 0DhPOMdlAbgv0gmCyKQ==
X-Proofpoint-ORIG-GUID: XHEkvgF6aAaSK6wm2w9g5KiAtoRMukjs
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23941c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=5dHLMf0y6Tj-fdnmM_MA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: XHEkvgF6aAaSK6wm2w9g5KiAtoRMukjs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170030

On 14/12/2026 14:39, Konrad Dybcio wrote:
>> +	if (hdmi->extp_clk) {
>> +		ret = devm_pm_opp_set_clkname(dev, "extp");
>> +		if (ret)
>> +			goto err_put_bridge;
>> +	}
>> +
>> +	ret = devm_pm_opp_of_add_table(dev);
>> +	if (ret && ret != -ENODEV) {
>> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
> 
> ret =

ack

> 
> [...]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> If this fails, we shouldn't continue

ack

> 
>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
> 
> Can we keep the clock lifetimes bound to the runtime pm state?

Is there even runtime PM for the bridge? The struct hdmi_bridge does not
have runtime PM as it is not a device. Or you suggest to move all clock
handling to hdmi.c and its HDMI TX struct device runtime PM?


Best regards,
Krzysztof
