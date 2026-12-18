Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595442;
	b=Rb+hE37SvPwVszPDDFpvTcGFaBr5M4/sBvZstbT56E8PCYmgyI69UBdCpo6B1dcdMLpe
	 kJaCwPXjKLuK2YVP4PlRaeTuAelYNCBthh/1MDrA9sklwg19h3eEolOFNIbCL58DRHfyL
	 ZQ61cxXM1AiRq8XPcGvNOqBryNuWvF9qBEmiiKUyhBq0tb7iD+1sdBtSd+SPt0PhAVBop
	 VXCWsw/9HnundK0riLYF4DkUA7Jx/tUrQ4hHENVuDe0y/NdCT93v58VWH44HB/NdmTP5n
	 bvUVQeLC7zyulsFFJDcFNU0SoLWK/m0L4wkDLPjo6yhzf1NQJQK7qPegy+obx1p1EJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
	b=cdL42W9teIgz4J3usLk0WkVPNIXwPU82tyhM7PPz/kBVjvwClYtJ96/h/fRdqIzVrIZ/
	 A5/BfnuZB/xayqFxJK/2qvbSazONwO9dZLj8hX5g+huY1rNQGU0/tt0WBlWknzMbJdpfn
	 XVxWloruK9Ik39FGsRUib3yAz6zIttJXOkV6280Q3knD7jN85ml7k8ugE6GEY6ZBvvfop
	 /NOmHJ+FFrpaOEVzbDNlikgzzGzgO8+u0QLp0nKM8Xt5xDsQtlvaKWq7fegJ+WswhfRHu
	 05ROfWTk1MhtYDwmsla7UeFwB88ot3m+lOeuQcGpUwRGt6fNS85FDtHazw4dVfUIBvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1018606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1018606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnb9471605
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=; b=ngvznobmQPMV7XNe
	0rouBtN3VyPVYGIgePZVS0ZGwwBJJ8yNoMTYZ8ltNbJupIQtydlSEzpJx8Ss5pkW
	UpPyK9O/WhcvYc7GCMUe81A5Op+6SdRQNE3Frx2JoqJMeR/3V2kwWCsEAI+oX3pB
	2s610+miGI33Sc+N5sz+itQ/8yGtenCSrwqhiHLow7Da/QvXytCUxPfIs61cefgr
	CfyJ70fSIIoiVD0K3GDAK0Umr6MYCQMvxPSKmqToiOTZKPkrPiTHYOzKvEyiKDll
	161CHINEuGHf0cHhZpE7sgHMqS9QbG9yrnhGqhUgXuhSKaMZs7K8ZzFGd9DdxvdX
	PI+0zQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9uxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so116765e0c.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595440; x=1798200240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=XnOo18Aby+bOT2nDgqDV4Gi4j6kXiEQglFP492rBa5QkTRU02YglchiPkzIzt+swxG
         PeL97+wxwS9pDPO82f4ZlbI0MrQijJsKRM1ls51AYYmo6hRAb+GdK2gICS/aaG7zB93U
         xhit3wIwSuBP0Lpd+DwsZ3twI+dcnbMIm67uE4xqdBjhCT3+FzbaTFez+VpSRnQGMc+Y
         Gb3W+xA2Sr+rceVwjwk7faFvFhg6BbQ54eWJZIsa3uaUwMJ2W93I7OCypneIlrw2S7DR
         qw3zg0UajOYxEyX/75UBz1mE04eV7kTQyGFUpSd5MXgwr7uZArpIhcHD5939QktGNuIP
         6aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595440; x=1798200240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=giip/DWy3GpGrNnw59kOp3GIXmVolPGzsbLrE/ZljsResMSBfRmyGdZQb6pbGJ3UJF
         KxlvIqfv47Csu4zTUg+CFk/yuMBGV7DL5vldWT/0jvN8DmjST47D/TRGw3sXpjKgmjlT
         oiKLmRk4lqCRLNBNTzAMn0OEM3dyFY9Kdmw+FksT5VGIAkvl2fN2JF7XFtfD+K4NsUo/
         OReHMjjkGXlLgVLdxVul+WYoBu6GcDlkOL5++KpkNv1P+tBPQDGMotHzXkJ1XCssecL1
         NPpEt5+TFcm9+JHCApENMeR/9IsDJ0GMmlc5VN5ldUkDd+7RpolEPDkjhZdDUUae+bLQ
         mhjA==
X-Gm-Message-State: AB4q+uEr7w0LMm6X3yYkh49AGU/aJbOHEkvfEZnZJQ0kGu1W9+3soewO
	jjYc4JV40PX3WfectsKY54bg+fL38eWBO+w8WZa/O7BiQzvKi/HvVC2j+OPHPVAo6zqafKp+XXZ
	Kr3GjwRKvNZSKEEIQhH+cXPETis3s9jaTabhaKnws1ObGxn7bXjyqu3XDgJsB3umlsnzI0alcLK
	3J
X-Gm-Gg: AZFdTZeAzDehogqi9ZZt6+t/vBDxGB95mjK7Uj5345TTt9XTuLn01qt/v4dbY4g/gHA
	vgcAB0A4oXve2UbBdrNqskhq/ITJKPwLRmxiGsutzQ9Yfp7gsFDf9qutbGlHV1jpvd2XOXMBE79
	6MFLu8YsWLKJbEiiWXd22WSZ2UaKvTmzpzzIPrXCbBUUIJMU1tcGeZaLfLXb5guWsaAG2UXOdvK
	AGZ4AK89kYH04qrYAzOHDCp1UQTjf5STc7WeLHFjZdfJlxekoy9/pIpMXJ9+Oq1YOOlA+tB2IK7
	Ff++x6LFppHuqRceJwYYbL1fPzlkeD8l9S5Z5ABMKFQhvDQY6NTuyXimjk8sbAg8GkivRDsIEws
	kKXyN2bp0GPK00ANDxfM/Tiu4LxUG9csRPhI7nf895K7ZLpCCe9hFdOc3WnAVP8lkKS2z3DqsXL
	x6PRJAHA==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803594e0c.0.1797595440049;
        Fri, 18 Dec 2026 04:04:00 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803560e0c.0.1797595439613;
        Fri, 18 Dec 2026 04:03:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm259688566b.61.2026.12.18.04.03.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:03:58 -0800 (PST)
Message-ID: <ebb2d90e-b6c8-4641-95d7-d0a141500861@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:03:57 +0100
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
Subject: Re: [PATCH] pinctrl: qcom-spmi-gpio: bound the bias lookup of the
 debug output
To: Guo Zihao <guozh23@xiaopeng.com>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4qYuX/1YI0iv
 iWW2WIsIPT4ecaKZXE3wvRWkztGeLT9Vi1jktz4muhnlnYs+OR3dohISSOi9H1WnGdnvMRhxxS0
 tT1Kw0C8j0cKyhYDVE3/jfjHYghgy7o=
X-Proofpoint-GUID: TG745RLZH6RJZIrs5FiasApQUFDqd9wF
X-Proofpoint-ORIG-GUID: TG745RLZH6RJZIrs5FiasApQUFDqd9wF
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b252131 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=EUspDBNiAAAA:8 a=vyYoapnDgiOq7PsAugEA:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7Bo3Qu1uB0bb
 2Hrctdfxx4cvzXw2MDtZMYJwLL+6SY+EQSdChYfzt5pWZUIvl0KPQoWZgH1Ar/Dpbu/nVpcU2jN
 8KCRLPecTzRW3ZxUQta6i/a4EwQF4e4I3VZ5Ow3bGgD9lGD4tCqJLa/dy1A2egqcfQRIn5wkAC2
 7U0gXgFnWxrFtTLo015uS6TCLBjndLDVP4ZdWgA2Abmsz2Y8Mo0hGipqsmwLcef91VH2TTMWhiD
 +YuzSCJle7XY5aqzlqeoc+zN7Z9N8DUeJMO0OUawWFcgCnipTUJPBbtQnD7OFFss5aeFBPBneD5
 mdBJL9qaKvFvdW8c+9NdaKHchHmIm8iSOqhnr6c6bZ3l6SSj/CpWa+/wZf2f5pmC0dDxWZuLV8L
 Fgk5BftewxIX56p+kO2qr89tZASPr9NHOGa+bzAR7g7notPStIYI6QQpSz1MuSHUkmz9OPhtGr9
 2o5KONHRfFwRG4VpmCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On 12/18/26 3:24 AM, Guo Zihao wrote:
> pmic_gpio_config_dbg_show() prints the bias of a pad from a table:
> 
>     pad->pullup = val >> PMIC_GPIO_REG_PULL_SHIFT;
>     ...
>     seq_printf(s, " %-27s", biases[pad->pullup]);
> 
> The pull field of the register is three bits wide, so the value read back
> from the PMIC can describe a bias the driver does not program, while the
> table only covers the values it can program. The value is used as an index
> without a check.
> 
> Print a placeholder for a value that has no name.
> 
> A userspace copy of the debug output with a pullup value of 7, the largest
> the three bit field can hold, indexes past the six entry table and is
> reported by UBSan:
> 
>   runtime error: index 7 out of bounds for type 'char *[6]'
> 
> Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---

values of 6 and 7 are reserved indeed

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
