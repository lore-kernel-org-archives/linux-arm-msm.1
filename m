Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281506;
	b=V+lJgVcCh3ZyEoDsB4jfdTbnWZcKUb+PIrFblfZckvgFjjQDtDMuxyzbxde5nipDl66i
	 uyh31xGVoA0DcrgPdJ7BtcvRdPtoatPA9p1/tOy0hvhW1CgCLGeK0p1TQ08tatbLk6mUJ
	 A72pYpDWcAh6YmGurLRGc7vamwAkluJWHnZgoUkzyvQsn/y2icjVw6ZMwJBIlJc22C8vT
	 8VtqhcBrO2bxTJh2Qg8EpUa79Y6NPfshBaHSoVdP+4kZ3WZzFRP8VptRyZMpO5+CtD8Ar
	 S1i0dQ2lsICNSSFhajBAnQgDWQSyhf7IlSWJ3effRYPBMTFQyhTwJusagZUQqs5dU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
	b=JUIChJeHj9VvY3C2eCVjwF5uqeX/6zJCCA6QsB0cxhXQLBXjuCFAtNrGcobVYmaSvMzj
	 9o+c+5y/AvTG6WeBBltp1yQYQ2o+ltLWY5FO/IoPY60lB9XcjktELKXzoFHvnpUzU9Lcm
	 xz7KyvuXbYWzmrEiMnV5452SIOA+8pyuRjd4y+oSRSPx/ZP24Kw1m7mFWROPgO/0sYRRo
	 rT9yhlEAJQSwQR5Y2ZO9B/VVOacSK3/jQFrmM1sU+tLsB/txmdOdiU9897aF0xNOk3qRu
	 uZlNrZoLUtcmxOU6+OySE8Mg88FcAuEYlxrtVDIy9Co/2LW6sbCkh4wbQ58ucZKIRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dL/wxN5G";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D3F606A336
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL/wxN5G
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kV0n607836
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=; b=XOJKNlQIpibWr70H
	z8q9hdNimaKViB3WgcQazqxP/EpfyH8yIihY93fgyqrjpLETE8zPvdAPc80aagvI
	Td89xzB6aKeRzdsogYGV58DVMFJdkE7tLG0blHNR5uOY0mJnVIMHI197nxB6YpGH
	wlMiOU2Rh6+HunRVX+VIaa50nhWvBfSko6yCQ9vbMB8w/g0exNPM/UgllxDs9XDm
	kGWKLwMgVb5KelV6K4R7x12CcTuhmq4VNXS/NdiWN36d2vOIvzb/W5mPbUful0RN
	Lx+yBpA3R+ZL0R7GewjK+G5rsbKNLoquCeE/lv3wxgF5i1YejzFcq7kwHaTm8gz4
	FvLUug==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds5ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:05:04 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8b260bb4so8158019a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281503; x=1796886303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=dL/wxN5Gl7+mCfySTB9WSvHCsofVcjd8x9TIQtOn4niLlv3phwiabr1J+tcFHC/cIl
         suYu5pZaueNVjhGzjvnfaxN2tHc0yTH8OinEn4H4LKdHqdKnj9aBhOuNycgOFHRjkaRO
         FS0iMbFUDB/PMNwviVcD03aymXkdJm8MV2AZLL/9UKYKIS7zPbb+AZO7KxMzfMdJxhzu
         9chrWPul0Zkycdfo41pB8Fotcy7QxHGdecdDxckXGWynM4hHc3MQvdI9eeXWOQvGMsBP
         w7EJQMRX2KrbkkjlP87QZadkbjWGYIz25lU5HBykxsa7RAFxiGaK7zq1HA3j5KC1/Ufm
         C9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281503; x=1796886303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=JUeNN5GFx1vGEPS/fuQTbhiRg3udwFgncoJbE23dDi14MQ9lzohurx9eBA7Hct6bLS
         1tZGWpL66JZ6OohIn2pSmmZWDhlVtT/O6TuMpvKp6FUpcz8SWCEc4wGSSIsaDC1eIKf2
         frSoQg4Y9s1Z4PIu8zSQnmRUDtsOvChUctiVGSCqkldh92fL0qBGsWzgvvwCg5sQTKlH
         903/yjFNECBO+hIZ/O4Q/qn8q4g40gO1/QXsLf1A5O1/CsOjop+jCmczbJM3ljOd+om5
         aZr89UUF7mv+RlWP8j5ynefXlJaAuJ8r6/bv5G+Nij4xwPoAoXISoqMz118DmqRkKIA/
         +ZAw==
X-Forwarded-Encrypted: i=1; AL+hErGkPwZgZtwV+UcFaqbYbLlkEnZMKGf1uj2/PsLtRN/dqgUNTLHsPVFivYlwlrmjy6iy1x0nMZwptoK/MCsz@vger.kernel.org
X-Gm-Message-State: APuU4Z88dB68wXXCq6rCC4F+qGf6G/qu+mw+xzsHCLISeKskKWVBw5Ha
	Gckua7WPVznfm2f1HuCnCm6JEqLi+WLtmAiMR6r1BnLPpNUzipscxmI/ozPBG9M1a2ZrIXB0Uqb
	Opjn7u9BL7csW/ssfrvYDiZYfP4BAhIYwkJ+gLT7jzouLvgXn5DI6T0jH3eZlX+F6TKLM
X-Gm-Gg: AZFdTZdw9un7dpmC8kV8a3przjGl40Oos2zKzYIr0HAciWNgewK7M1OF0kYcqDsMgdI
	vrGR/+PKIUjh6Zf61NBquB9l7mYjtswSqyh+YDqgAWV8w0rInL1lOjuhnv+u2ZbTqE99W7NvW48
	Er94xsv/wTAnzkZWL1PXA+yp8SItBEaRFY29pO+CcXqlJuTvGEL07SU2kyeHOefU8IZWMLdeQ7o
	DPj2hwUe0tDMlylhr7jfcLZIkkU+yuyYqt1TY+K1DHRaV6u5uvyHdAaaJjFjJI3Ab2KMLRaieeR
	LhMqAxQPx1U0y3vZRX9uFxDE5GOlJVG+tocL8Rrvbs3u650973uKsuK5evIH6zT9g5aGMnxwpvi
	c/0NtEZTSNYth9IVqSk5fAjHwS/bPRwVOwcbRc65Sk2VWsES9EwMv61UqSESBIyZi7lo7plkdhn
	zOBg==
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057159a91.20.1796281503442;
        Wed, 02 Dec 2026 23:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057086a91.20.1796281502400;
        Wed, 02 Dec 2026 23:05:02 -0800 (PST)
Received: from [172.20.10.2] ([223.188.104.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm2871837a91.7.2026.12.02.23.04.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:05:01 -0800 (PST)
Message-ID: <bac9843d-d77f-49be-bb94-2a2e467d00c0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:34:55 +0530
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
Subject: Re: [PATCH v5 07/11] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-8-faisal.hassan@oss.qualcomm.com>
 <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Wm-10xlNTPX5TMgVeIWzBoQLNxulZZch
X-Proofpoint-GUID: Wm-10xlNTPX5TMgVeIWzBoQLNxulZZch
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b1114a0 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=P9BdI5F+mvP9aojgogbvCw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=o8eEje62bycTRHO6m7cA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfXw3wJqWjw131i
 HTw0uJAELgX4Vxs8NL466BwS7FNnYiikn5uqFSOTOXjYT7fHc7+h5bh5xxwZOEFWi5c89P/3DxV
 3HFtA0QZB7Eb4646UNf+Vk9dZi5jxQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX8TAq8JWpnCyt
 iu30rR9t75k+mvz9avOK9Ejd+j6yEWv5MTL8X6krKCkDMuqm1OcmALPArpjhA9Gha8jPHvvkuEg
 Xmtq93zw/yXfAy30RgTeevbFqT0HrGd97YwQPPQOL2F0kogSlMHWlGOCp4ND0/UHklNdkxZFcc4
 iRzCaKHYKfvEF66y+iYJs+c2sSa2pqhQnCZMiHe8ZO0fC9m8J/GFKu5yWKw7lFF3ZRlwJrHCp50
 cnFwKUPF1MfcWxY2oyiM3xi1iV3CALYKCUr9nO/4HY7sIJdjSBo9V/60mHiKhO+oCJhilpimqOy
 uPN9wQRVHbQaOKO2O5BS2R/tE2pgtqebxaO26Mn2RpwB+nH0rhcEMnw93WWqac+Tlzdv1lpk44b
 y0HsAYDSL1MQj2YIKeGJ4wGuHe9nXwMyIPicfbFgTmK6D7diNlkqeZEC5a8BY/sQ5Cst7EtAlPj
 +ZTB9osW+OEqy/LyifQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

On 26-11-2026 03:22 pm, Peter Chen wrote:
> On 26-11-23 16:17:22, Faisal Hassan wrote:
> [...]
>> @@ -741,6 +773,9 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>>   	probe_data.ignore_clocks_and_resets = true;
>>   	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
>>   	probe_data.properties.skip_phy_init = true;
>> +	/* Controller loses power on system suspend, even with wakeup enabled */
>> +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
>> +	probe_data.properties.xhci_reset_on_resume = qcom->power_lost_in_suspend;
> 
> There is a xhci_power_lost flag support patch for dwc3 at [1], do we still need
> "xhci_reset_on_resume" or could totally re-use it?
> 
> [1] https://lore.kernel.org/all/20261125181116.121-1-26rote@gmail.com/
> 
> Peter

Hi Peter,

Thanks for pointing it out. We can reuse it fully. xhci_power_lost does 
what xhci_reset_on_resume was doing here, so in v6 I will drop the 
reset-on-resume plumbing (v5 5/11 and 6/11) and base the series on that 
patch.

Thanks,
Faisal

