Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887551;
	b=QGGcvmT6w1OtbeF4nzCn9RdcmqYIZEwZoAFVAhomvDFjsp/8o2c8EmeaG/84LQeAs6H8
	 6EULZls3+LpKs4wqgKccgZhTRwLqpb9rK8EGae2GpnnfmYAxQKV/2QgJVKG+cUw1W1Fos
	 +N0Icr8aVjnEsCohdkHZ+onvtJ5bwyjmSVvnE6BUtGb/kATr4ifRK9INyquKZfTGuWvzi
	 yRrpZwfdpOBlMi3r2ZOSFUNACp5wJbx6WsdfTBDPM6eAHL9Go4dRXvGQdtz4FtbWKWf0V
	 ecPaiu2yS5E6nCroTd+qhCQMFb+kZ6qfooMbHapqEkjsY8FrPEKBDfL61ovhrZohDPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
	b=Cx00obx351BRJmhSyKtA41YhmWVD1YAvjL64xiFAL8EhQiOUdPbIDcP68rkBq1yZIt3e
	 sjb0F71vvMfzh2z52r2gZwVK5ix0hqQ44c9g2sZhQIxtmxx0JDBYl25DMpgdZUMuQwQMQ
	 hb05nAFEFrcYMW5gENvONASP0vz19aXYcF/rXClV3LRc0GTA49E/DztBzanCuwMnQ+3E/
	 DPNW8/ybna5xjvn+KBUtO1j1VRLBgbmIoiP0s2w5TODwDeStu6XP7YZXl8iaLi83m3I+S
	 n4dBal4OCRolA6N22pQ03GBAyH0KjDqqTZQx8DM8ShIAh426hsXL3j9Iu2vZjzQ5AlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=acApSjOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfLD45sG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D78F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D78F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=acApSjOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfLD45sG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3nZfs3562441
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:25:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=; b=acApSjOnpUj6qCss
	7huNLI/E6R5ZBd/EL3CNgzLjUZFSxC3IKIbH8+OePNKqWdqPPg16sj32WIXeaRKY
	l35AXOfvFaomvTzqwjKilfYLxsZM3kudsN2ldkJpHsbSnuDjqyTFI/K3bDF2+Cj7
	eIdfJgBVHlIoQ0DinVbCccKoErEnCxVXfs0Ty0B7WBRb9x3InNaIr7jUi5U42fxX
	3SMvywQ35C7CMg8Afp78aEpya/Iq6UbGyjPuqGk5jyh/V/FvuheKMbxZKOVWb4x3
	CIJuon0nPuFAroaOkwDRRTNeUD5at0UEElQFpwNiDP31mNMiNj9MG/XBAKALhhtr
	wQuMvQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpt6j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:25:50 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so1071922b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 23:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887550; x=1797492350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
        b=dfLD45sGordgU7iVRcFavItNC7X01KBaypxYIOCAhkF7Gc5fRfobJs+NBnPqIn7nW/
         TS3y6TuERKO3m2Mh0zhXpzfaNWkiEqX1sFcnLCXvqDo8wQkgW/nsFqIMcdCSK0OkZDmu
         OuYrG403odTUkvilGBO8058IdN4mbogtt6C9VhA+E+cwJbxkjJD9Q0UaFuklTzI9Bm9E
         Nuf/AYhjrspVS1by+VApHMClSesHPIr69bptmDZGbq+p1wmRpy3y8uA4vZLVwk4nBiCy
         cYeoEFg2/LBseSQC6luSukaydSWHlPuEiiOxDwKqoGl8UP2okf2lonr2wEc91jSAY3wT
         OKyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887550; x=1797492350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OepFUwrfKHIGPhgJ17BT/UcnVY2PTJ5R1YNRam+w3O0=;
        b=eCzXEYgCMIpaHHiFJ/wRhmuAovDdj91EN5Uby4EY0nC04mfOyBaWjJLcaHVsppczZx
         J8r7UZSKxnQLon+rFex7fOwQE6mtQUKxKqs07nJ3CSbvAnBLRSXm5YC2YYF990KtX3Yo
         OLDK4mfZ2/thUeu33dzqvrb+sEqVowK0XfiYMZebSZNuye3fd72e8VqwtFSCTzaLDYbP
         QbTAC7F/WgqYxm6CybmT0cIXqa9Jtk4SOvUyH/yrXfbVxT/SYLQq4ySYqAU4tVgDrcnl
         Oe+kAsq0z27AYLf7uPd70uEyTJtCanOwgN0i7cPpvLagGcbbsPxKoyOmzJwte6nZuDJ7
         FoQw==
X-Forwarded-Encrypted: i=1; AL+hErHlbqhfQHIZD5H4jYHQdZUG50PPLA9sY9QllfOzXR1uSbSXAeFpziS9PYoGD/zibEu/ouHOpPUZT22GLN/J@vger.kernel.org
X-Gm-Message-State: AB4q+uH06lsdTNgyXfAKV7Ooo0s5Y2oo44WByrpnnLZLe6bmc0lj0mnk
	2e+60Wlzvob7C8plXO3hXs3QLspx9OpJ65RjyTiSdviIB/P4s/Bhac4zTgYUcXOlL6ReeMOOFHR
	9Zz6XPyra9GhDIDRS41lZJoeymIFKIPo7TObQm8h9ZM08zT4gGC3vDt3g3KDDcqK6OV0+
X-Gm-Gg: AZFdTZdRLC3Qz5Canli7pqvH+LKURtLI8Z59/bNs3IBxR5Dvd4sDYsC5BbDSXTh6/tE
	Sq00NTKDx74jEJYIFret6Yq6y57eRiAfw59qNoW1WfZlffFutIUlEirys8KTpqEJjLL3/yE9jnb
	+RUdVoHI5pXUZZogjf7X6H4BMizUQlotUmCRC25zfMUiQXOkWDcx6piiW5tnLGlSvlSwbR85aGn
	Xwyo0afnJOcwpp9QNuScC7bv+ppLxA6WU47+b8nefvYpIXL6byIyZbpCnMMdy3PUtr7U3AHIipg
	xYT4FDTspjwAbS1Awx2o5tUJt5L9NVv/kRpZVdreAMkPWnxStCoQWSRFNqIap1bYegyT9vuPYE1
	Fz6HrzPTpwQG/AQURzU9T9laJX+xe/+gboNP5cu0fvAvMOcjpNp1IvkYinGxF7kJgVVbpTBXZgV
	f8aw==
X-Received: by 2002:a05:6a00:450b:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8e6678bdc0cmr1440350b3a.15.1796887549768;
        Wed, 09 Dec 2026 23:25:49 -0800 (PST)
X-Received: by 2002:a05:6a00:450b:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8e6678bdc0cmr1440327b3a.15.1796887549240;
        Wed, 09 Dec 2026 23:25:49 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm1489181b3a.57.2026.12.09.23.25.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:25:48 -0800 (PST)
Message-ID: <a487b15c-53c9-4e42-947f-81e39ba9d7d2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:55:43 +0530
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
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-arm-msm@vger.kernel.org
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
 <axbpV8Q/W2OhXvQw@opensource.cirrus.com>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <axbpV8Q/W2OhXvQw@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX35JHsOC+bqGH
 nxBtOlAshvo5DS8iKVKwXItXDfVyt19kBFRaco20kY4M9N+95yJIZ/lRiIKZujipPUCgyJwrNv+
 w2k0SlH8iK3rOIFNoqxIxFB32dKm2dQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX/GiukpRTYIct
 QPLWoR20bWK1MLY47jiEsYhyAFEeEWf0f0gi2a+QiM2qWG6vlIfixqFQkhTUFBht8qcM41aCIhK
 zZfNO3ea5zqEpOzKfwcfSbphrGnd5dBtxVeQAbjmoeg6CEbc71v0nCxaukOhYN9rJufQ9/zf5cv
 08EK3m2hc9yw4JV3etrCjfOp69PcMnzyknrWlhDcyTuZgzVKMzI3YR4yLq/gq5WIY9VU+ue9yXr
 Y3m85s3rurZ1GjY1j/UfDTiR/yGm1GzTmqnnGYfQw41gdR7KiDyWwJbGd876wHG9nHxDeenCvnV
 BrlaYHAS/wX3xK2HLp2Lj4O3UClZjE66lxkZVIRudY8KKeP4Njs84pvoiLq7jgT1qlQ42rBHI6X
 7+OH5U6fmViOK0ri43lTBmvKMGoLmwffOJGsh+6JuJ878jT5mi+ju4vdrwIqqpwCX3DPynRX4O0
 e2SzeNlrx74P58AUQTw==
X-Proofpoint-ORIG-GUID: x9IjlTkJH0w7cqY9dHo78v2qMHn_IMrU
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a53fe cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=R6QBPy2_wU1rOJjN0VMA:9 a=QEXdDO2ut3YA:10 a=0lgtpPvCYYIA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: x9IjlTkJH0w7cqY9dHo78v2qMHn_IMrU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029



On 07-12-2026 22:43, Charles Keepax wrote:
> On Sat, Dec 05, 2026 at 09:29:07PM +0530, Gopi Chandra Sekhar Reddy Kanala wrote:
>> +	/* core is unset on devices that are not sdca_class_drv users */
>> +	if (core && core->ops && core->ops->post_jack_irq_process) {
>> +		ret = core->ops->post_jack_irq_process(core->sdw,
>> +						       core->dev_regmap);
>> +		if (ret)
>> +			dev_warn(dev, "jack post-process failed: %d\n", ret);
>> +	}
> 
> Would it be slightly better to register the IRQ manually
> using sdca_irq_request() that way the driver can wrap the core
> handler with the extra handling required, saving the need for the
> callback. Might need a little thought as to if there is currently
> a good place to call that from.
> 
Thanks for the suggestion. I'll look into using sdca_irq_request() for 
the codec-specific interrupt handling and keeping the generic SDCA 
library independent of the class driver.

