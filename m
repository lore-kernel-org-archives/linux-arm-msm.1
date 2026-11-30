Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040446;
	b=T7Ye2RwyHYe5wFtgDZ5gjiH5LTrdmqNnJddYbFHT/aobOdd6ag87oOqMZGoQqKWBWWez
	 kDtnS0hdVv7VvqNDhq8hYBKHGMCoF5NXdUUxM1qDRBzN+XJb7XlxLTVzKHqzx76sLa+8n
	 PCOdELahuR1JjfD9W0SFmyU5HPLS/muqE2qBZzPJcFgPhj1qJWo/qRMFddtLmiAP6UX+V
	 mmmjdRxHxi4LFZjr1b7nB5uO0Koclah0LhkbywSc2wc2hNcfHrCI7pujqo1avF86E5UJO
	 O4F8tmhFufIzb4j0zCx6fpAJOIhIupdWCW7JAdVb8NQbpYhij19fr0ddAVY214z8Ycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
	b=aIGEij8kjdDck52dKwg2pdbj9oT6A+VV/v/pgExgO85Dfuv8+qyHSIWZnTW42B5u2q7/
	 /wPRj2c0rRe4Z6vy8riOUeR38DP1re3Fsmvh3yPM/uyIVOTXQLPsS+tWR99I5575BRE5r
	 IphoIz7xRotuOdUxClO6/kfrAu1vzLeod06Xj7C0yL/mFylfN6lFILS/h8KMwKFX4dqlU
	 ptm9ymEVKMfrtdoSOjwYuQhbEx9/sWZr+o2qRRvy7RdoUBjNxvWF5M3FZtzCG6iPW62kV
	 uOVL5ZfwkNUbsV2H+3ewxLLFfVeh7jro45dfdZNVTsKv3JYixXOhT7Ta+PBGFGdajeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpCxis2+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SffiSdVa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C63606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C63606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpCxis2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SffiSdVa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3bEZ1431331
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=; b=FpCxis2+OlT2Fn0g
	G5XuQgfhNtqlM9ZbzV12z/6FlcBiOwhTwDXtoAgNu/lcBPFuBj03e2eh2NLm8Mwn
	VmSm5m54VbCSS9Hh6iOcGfPwSxNbdX7HYNsu17+UuyssXqNt6pwUVGkeWCCzxcBR
	2voaqrpTTweX6y55NHb6vsoG1CvwFe+bEHAV4PBjQq7L9TYUDG5kOuIEi7VUk+zQ
	RDywvhqhk1GPN6ziQzgcfBycPnSSJQJaLHzzsh90VnzOkYDXzh+zd60R/EpyYTda
	8sY1zNkh9kWJc9EUBV2oYlBnbgJ3A2AIVwIx4LcBVQJKS7R4XF4jQ0XgKN3MocdF
	ubm/Ow==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drf5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:07:24 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46788f14fe6so3618437fac.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040444; x=1796645244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
        b=SffiSdVaYvoJ6ZPWE77ILNGJ6xwQePVYXIcRCmjL6M1mmpFZzSU4g6iMp2ykCDa7dv
         Rgk8m1bpnzBf+4TruNxL6NLtC66KTKBQlcFZLQjIAA4nin9sh4W8gs5a4guk+cm3+B5V
         VWD8sw9S4KoGVFDrSMWlWbTrrAAgKip/0Vw9minmKfPaZUhI4JG73/CdW/oRHT9LYV4Z
         I5cztsDWfA2gJYzVFxaUJ979magGhDesO6dNo/bviZo8Y7JYV8Pr0IzUFFvTCvBVvf3V
         hc6/vvZheq3mgWvCiacrgMymzlSciK1B31jjIxny907s/z3WFqL1JArQi+OKZYMpHts4
         tesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040444; x=1796645244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
        b=oftS+edtTQN2zT4PaqmW4Nawp3FxO+9IW26uiOdEg0VSOUMaS92k07iMI0uIHskhln
         z8KCuYd1zQSY7P06ilpmIBwFdE9V00rr30yGXqyzEGIoDdI4eg9GjI7Nfg9lH63Sy6d9
         hYhlGeix4+4dLqc3zMo5A7WXGaFwdMYr2QVfbxDxYgDr6J4iHTWooDz60oih8/iE+zcU
         iHXlvSnfsfdrOSvCwm2FXq/TSb/f5NIEyi1/yH4yCMsmquQU6p17QXHc0Gpq+KWSEl15
         MFbgZpvSU1YxdbECjq688ULpDFWuPEU5bQ9/A9hv8kvAv3KXscH4cuMqQaeR3tm6Lt6U
         7T+g==
X-Forwarded-Encrypted: i=1; AL+hErFXu1uJhEQQf+HAtTsbpTzDejR02SBgMM5xh1aUKwT6BdgVoiNBL8+obmFFx66hGsoH98YvYfGhpmU3x/yC@vger.kernel.org
X-Gm-Message-State: APuU4Z93qn4KmuNIvzPVFcNg51NhVohYqJj7TR3JzLZHqN67YYiUo73W
	tdjZKFUFuxL5+x4t5RwDJTvc4tgsDRNIm2/e9HGmy6t/HrQ0Yuk3tW1XrKblcxMTE/EUm0luTzq
	vzHdgOFc2sY7BpKjywhFdW9fJlrgHkxhAm4GBO8AgLkzUJGa9Yfnxy6wpOIbt9mw12Sm7v5lfeK
	7x
X-Gm-Gg: AZFdTZcPSZqmCrtDmPBM/vso9kMqvAC+467kmmxfvLm+uyQY1FPWI2FJY6R8tqaXj+Q
	6tPDbxPW1h64y4ADXCX9DAkSbh2RP+tNU17rPNBS19XcKM/zX1AYITE2g2spox0QKnRTc4Ir232
	8g/5XmGovg5UrS4kX+oep0wsJRPO/A6BKub0JAl8tcXLzt3bR2m+ezRqGMbyW7j6HZgONwnszzR
	MmkuWDZp4zDOFTygF9mQ5XaqL9LfbBgt4xhq9bijA+ikwRfDNjJi6Nd0UZXugWotO6TKIjp0fs6
	u+bI2di5k/51w+h+Ukc1IKvyuDRqNzXP9DsQpw+lZhhRIBbOpLrDfCdexB2wG3KlS7DxKNRSa/J
	ZrHOnzWLFfXum0xpDD1pGseRFLoTzL+fmGQ4uNKeOPnqafpvs5YvTqPcA9HrAXRRNGBUtwNs=
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr35927753a34.1.1796040444085;
        Mon, 30 Nov 2026 04:07:24 -0800 (PST)
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr35927700a34.1.1796040443643;
        Mon, 30 Nov 2026 04:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1161350766b.83.2026.11.30.04.07.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:07:22 -0800 (PST)
Message-ID: <73672f35-f705-4ee7-a45f-3387a6879d17@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:07:20 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: sysmon: Skip shutdown-ack state check
 if there is no IRQ
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Gokul Krishna Krishnakumar <gokul.krishnakumar@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261126060728.784236-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126060728.784236-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: IW8VZw4Jq55oIu1lSvNGX87msrJCF1Ts
X-Proofpoint-GUID: IW8VZw4Jq55oIu1lSvNGX87msrJCF1Ts
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX9bCXNLGBzOTQ
 NZQePR8LzD2xGSGEFFHQyk1gfMIkxebMjEpCYJ25H+uOnEoZnw/CkwTkobCMiIN6KWPpaMOpK5z
 x+s7FT9rKroDQczki/TqCXpZed0cVfTBpmFiS+MfBksdykGQVTWm+Eptq7sy35mU6rGKOI+O/pT
 yaRZCj2zNO/mr7tGeQkThdQlD5dxhvxkQtIAc8K+mh6lY14t6ZdKj3Pz9w4f3HbVkLl9iVuooCf
 LkD1k1U2ocj9+pjURtA/SIBc7u01O9I+8kuVccJ90sKYuPLtMBJGjaEgB601c+dEeszIoL6x2PH
 f30hhQ96AMUvaapisqkzngweRGtA+gf1oTaSXb6Oj2CRnzaBHlnCq1YK64ODtE9yAF7CJc4NsH1
 dAN4aY+JCc3Z7JJB9GqfB7wcRuv7tS5jAuxY0qV+Hc3KQ6U+gDCmAjgQaW4M/3V7VwsKZuGc0m2
 IeFIvmI6r+0Wd3uQtsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX043u8txZnzNS
 jU9wXNSYuLCsp6V7mNGTIsDEvbx9hMQpkKE/uWl88zLNFGh8du38yaWV4qpQ5c/9bm9U2cbvlia
 AeoEDcsE11xVaaUKL093a0rEAMSq8HQ=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d66fc cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=SiA4zVNHqshW_H7siuwA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/26/26 7:07 AM, Gopikrishna Garmidi wrote:
> Not every subsystem has a shutdown-ack interrupt. The SoCCP on Glymur,
> for example, only has wdog, fatal, ready, handover, stop-ack and pong.
> In that case sysmon->shutdown_irq keeps the negative -ENODATA returned
> by of_irq_get_byname().
> 
> When the subsystem is attached late, qcom_sysmon_shutdown_irq_state() is
> called with that value, irq_get_irqchip_state() fails with -EINVAL, and
> the driver prints a warning at every boot:
> 
>   qcom_q6v5_pas d00000.remoteproc: failed to get shutdown_state: -22
> 
> Return false early when there is no shutdown-ack interrupt, since there
> is no state to read.
> 
> Fixes: 16472c99f469 ("remoteproc: qcom: pas: Add late attach support for subsystems")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
