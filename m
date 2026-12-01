Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121851;
	b=P352oDJ9QdhhJQxiTkFVC/v02ocaVjG9DPzA5pISs4uNT409osRmQ0ElkJ47QtNJzfpz
	 Pr6YiWd02h4VzBZUOHUuBeeT39MqwQll+BrajQwpFddHLSOoQEpMwqbwd6OWiqQ46hwn/
	 KeAZ0KFvVxhOiYvtrHUSMs4fBavgRbgsN1WzCKqTU/crgBU2nRQSPPKgmrYozCDWED3Jv
	 O2SQNGzGhIPr/VGfiDxqZC4ICBU7Lbgh23sviWx73rkSO2DmCvLpGNUWkDL/TXvVmmSbu
	 T2wQThFKzluQL9MuRJWCwEHDEfaH2I1JPUyGZvrI6YHI2SxHp7feoIztrouHVQ5gTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
	b=OyRSRETL5ZUDS151oDlGhHOiPs5382IFSht3yJty/uyOU7cmstyafbXGQDrdmsz2U6/T
	 y5qZ5FJkYZK1ah51gAedt5fi/RPzeiMMa/yib67gpQ7BkWmOWk8ISmtA8uI3YM6YxrUyL
	 fFGCl6nPttABIPr/QTdfZgqO6cU3GGwb0YF/L1RzF9fLG/+LBqWdNGTklquOXWZ1J0isG
	 yaEr3KyIrY5KsrdPpGo45b3Igc7nepG74RXWhhhgP4rhilEYA6PcPMbnAHnwE1R0R+5L9
	 YEp/I0SFlOZ4wPTlADY4CqqLwKcyKwHL1r3NcF0zctZ+UlV1KYOAsG/2BIWVoNH3TrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlZWBVXC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SggWcBPT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59936606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59936606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlZWBVXC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SggWcBPT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQcDT3654906
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=; b=AlZWBVXCKkiDq/VE
	UdB4bd6vmOvG8y/E6kW4wQ5Gb8bXSVP9IGBG3YLNnX/YwHf6Ipo9SIhEc7BpLKfj
	vSJlmFA0zBIoUagT5OrZF+E292zrfFreCW2XYkeS/SFnlgmucBRIVXZckQ9UrzZY
	7e9eQEP57QN/IqblLuE1y7IbtVMOIRxcPh343gefQrOJqVxoAy/hINyoMCOLpu6e
	4U5ue+WmWg6nBnEcxt75VRrssNVUAgA0CzDTLwobZv9Z+8ffLo3JoZeDq/xGebiA
	ZWcxWXB0iLX06/0+jxFVQcO2PWgg6U9iBwUNCK+cd7GEwfUsHDWTU25kZskAXVIA
	vKCi2w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3m15w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:44:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so16778461cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796121849; x=1796726649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
        b=SggWcBPTtiOLAuLUNrDUXM4V3bAxmND4sJzQ7XC0+Ds8DjwIBh9Xn3L9mYZpnm6NUc
         TgnNDqjSg4xe5McCHdrvzlb8hQjkmhoE19suuH+SWlXWtZzeTQ8LE+qmANjrs28i1NTE
         ov80pivoLQAmbXmLzj4rFlvRv5V5BIDx599YjUehJBOHvxLuM6Ts9BNUP/3r8Wxel19N
         49QjIUnjkPbrHrowQkcYsZMYF1ZzysbudA0zksUY8LUtH9j5LiNFWk9yXbDYXviC4/qM
         0uofP9NXMIjhB+d2NG9YSQKavWyHc6o/xCF6XqI4mPi8mkNQVfd92PhS3pfSjybnH4ib
         p7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121849; x=1796726649;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
        b=x8NN3LHSM5DTHp52FP0Q16t1O9/OPa4ngYJfhQ2BetfLHscJWbeNoakPxMY2rg4eIE
         Sd6rHg8e/BHaz84ZPV3dUgea1t5jmrayxqaBniR8YAH4z2sWU5onbT4BUnTjEAgw4QIx
         ITPqTytFK01BB94oQy9nwF8MhpQVKjFqFT3TgUirEyZrTRkQAinwzObV93Ku1hdmPduN
         mFyu1LagPvkIKrfFTiGcjRFaJc7xh9PItARBE9Tl+iZ+obvmyGJhoHoFxvUJBwEA/xCp
         XYtE4N2BfZFEnWVmR7dm2TobhQr9QMRk9HO7jxk9fThjbORae6FRW5ssXCAfjObBfe6x
         hvDg==
X-Gm-Message-State: APuU4Z9dw6mecFGN8RL8SQnUDQQCSi32LcnW2ps6afn0GOCWyAL9W5WH
	AcRIynT9ZsYe29g/JLGiccsom41h7upCADFtnCzWil+KPOlzaE1T8231Tzg6BGYjCVWDl1qlcpg
	nFEFmMXP2KXFTmsPzxi6FDM998z1uisDgy80MW+9FV3NeJSepecjdv++8kM/STaFS7AGf
X-Gm-Gg: AZFdTZenairpUuuUZBH43mg/dpFtctTpDStDG7gJ1QpqMFp+DVdEnwsQ60QtpovJ5p3
	NXY1XEq59urwV57yrU49fTtiVsLhuva08ZpUVwhU+MVjRpXTZ89yEqKbgQJ08KSyP3RmXA2cGbH
	GCE+alxspKAJ5iUJY8b0R8GmtA32R1GXU1LBUU1eR4hg/KU5hgyMGYC03PyW7RM3EJWDw5Ys9Ix
	ZDj1gXW5tPVq2bjU6E4ihi0OSHDd2Mitc9mP1UbI2cBA9CnXiH92eYVwn4tSMWI4WngncKLy5B0
	9PQpoXztGoqL0TO0HAWO1zOC8jGO0ulkrPmA9dQB1G/79fA9SF9LaD7H80TeLFpx0iJjZHasGrO
	IMlC8UhOJDotwRG5BrgEAxYkBsjLRvxDIRh4dlNxNOpI3FVLQzTXXiyBgKqeRN/CcttWNhA==
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr628436271cf.5.1796121849384;
        Tue, 01 Dec 2026 02:44:09 -0800 (PST)
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr628435811cf.5.1796121848813;
        Tue, 01 Dec 2026 02:44:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15488172a12.4.2026.12.01.02.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:44:07 -0800 (PST)
Message-ID: <f86abf69-8e3c-47d1-ab73-b6847963142a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:44:05 +0100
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
Subject: Re: [PATCH 1/2] power: supply: qcom_battmgr: Apply a USB input
 current limit set early
To: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com>
 <20261116-vantage-battmgr-v1-1-7b59157377b7@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-vantage-battmgr-v1-1-7b59157377b7@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zO_Ei2EV7bcIuN_NzvVBe48g10dln9tc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX1ykoj4q/wqeG
 g3QzjafSBEgxljY0GVT8Hm+gk6YNuDnVPmY7bE3hBHvsYko/LOjACRQ2GeN6STD2yygK3v3A73x
 XlYgKP0t6uIb5YwRlluHjW9GARpTzRSMn6uvRDqupmcVYEUKSgzdWTGR4DVJRwb0mIrJD8docw3
 VP7fsVovNLNLI/0upChyh05KCPQYXqQZJry6wYG5YgDNdciG9HAhZ7/n3FgGgx4JmOLn+DSlnLw
 tvgdvjoFtkGC+LWfwP5XroGx/EOxNCIcKPS1wcP+rF6oyZgEUYgs6sIR7EBYWKqaLYVSDp7AmCa
 b/WAjWvbR5ifxGR0Mq8A1qlagCiAtiqjnAY6dBz3V32YEGN1osaifc/IDDu90aKTbQfNSiyPbxD
 4vkj300FPvHCJHwz4Q7zK3IqnKqxU4xGdli7ThMtD1219nCHk3tdQpjFnfWfY39U1g3vVlGQn3v
 8aZxczdZMqHaLp38weA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX9QDelu7G+C4U
 Z0O/enY3k5HAPEK7se9bHpMtVfhvBkGZsI5oDYFGkVEEssuqCp6ouNPY3saAHK/Ztruhbnq6pvC
 cTTLK8iwaCq8JJIlUbZwtTTAUspb6i4=
X-Proofpoint-GUID: zO_Ei2EV7bcIuN_NzvVBe48g10dln9tc
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0ea4fa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=CjxXgO3LAAAA:8 a=2ueYr67G47rI8CukiLgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010042

On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The USB controller can report the current a USB host grants, e.g. with
> the usb-psy-name property of dwc3, before the battery manager service
> is up. The input current limit is then rejected with -EAGAIN and the
> firmware keeps the 100 mA allowed before enumeration, so a phone that is
> in use discharges while it is connected to a computer.
> 
> Remember the limit while the service is down and send it once the
> service comes up.
> 
> Assisted-by: LLM

This tag is no longer valid, please switch to linux-next/master as
your base and run checkpatch

> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

[...]

> +static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 icl)
> +{
> +	int ret;
> +
> +	mutex_lock(&battmgr->lock);
> +	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> +					    USB_INPUT_CURR_LIMIT, icl);
> +	mutex_unlock(&battmgr->lock);
> +
> +	return ret;

guard(mutex)(&battmgr->lock)

return qcom_battmgr_...


> +}
> +
>  static int qcom_battmgr_usb_set_property(struct power_supply *psy,
>  					 enum power_supply_property psp,
>  					 const union power_supply_propval *pval)
>  {
>  	struct qcom_battmgr *battmgr = power_supply_get_drvdata(psy);
> -	int ret;
> -
> -	if (!battmgr->service_up)
> -		return -EAGAIN;
>  
>  	if (psp != POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT || pval->intval < 0)
>  		return -EINVAL;
>  
> -	mutex_lock(&battmgr->lock);
> -	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> -					    USB_INPUT_CURR_LIMIT, pval->intval);
> -	mutex_unlock(&battmgr->lock);
> +	/*
> +	 * The USB controller can report the current a host grants before the
> +	 * firmware service is up, apply it once the service comes up.
> +	 */
> +	if (!battmgr->service_up) {
> +		battmgr->usb_icl = pval->intval;
> +		battmgr->usb_icl_pending = true;
> +		return 0;
> +	}

This is the easiest workaround, but I fear this may spiral out of
control, as the same would apply to essentially any parameter
that's writeable.

I'm thinking about whether we should perhaps defer the
registration of the power supplies until the service first appears.
I'm not sure of how much collateral damage that would cause. Upon
a "service goes down" event, we could keep the "return -EAGAIN"
behavior

Konrad
