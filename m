Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328650;
	b=CRg1v7s+NxZBleo2Q5AGGEgPe65vmMWPt8F39BelfK/G3ohxYchOAMJ+jHWw8WLA8gZT
	 t4J+EFkhrkdq3nNB0xQn8uHm6ny27gKj3v35jMZXJpeBEO+pHYUuFiCxEcnnSatiZCYxY
	 7Z+RrlqYCSlG+C6ySepM3jE9ERTiPdSr0S8c59hppHtWYEYf2TM58VCF15cUHbWIxMRqp
	 lQrT6Wqme0ZXUHIJrzX6BFyCUxayZBzSNN1tX33zZVlDi4qpMyFzzibmcXJDcd0n2vfVX
	 dQGeTjdloRk9fUknTLMgLgf/vhYGlHIEimtQHZZYgAFktPjs7gUVsAd9dci00F/UDqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gy7EeJYDo5czPLHQGnt38QreDhAN8zNgNcxaQz9aK0Y=;
	b=Xt1nxjiJvfHCXZoe8mqrmccHntYgmWnavHgEZmndS5qVyA63QOdn+cvc/g34CQWtOPnv
	 K15EVIku240f5WRaulVKFE3+OJEp4fIs30e4oiJdCgQPPcOP7EZOf4YGSxHx9qpWFaEdz
	 MlI0nAYBU/yiEvNDAimhV/qt6k7AXTQQC5PqjEG/i1ehgzHjaDGaDOAzx60tXEiTckiU9
	 UKAJ/KT7KERfb8jOWdhCctygC4XxSBDVnlYP7sxNqwk3yPc6roH+21DLSCQ5jjRtVpXk1
	 PRbT7/hdPowM1y0hbG77oUrXXK6gg8GBInpK3GxO9xgXNBfoQjMob2alGEpl428SMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EGyy/zHq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSxZgOgY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1F0606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1F0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGyy/zHq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSxZgOgY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Lrfh726373
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gy7EeJYDo5czPLHQGnt38QreDhAN8zNgNcxaQz9aK0Y=; b=EGyy/zHqJxKn4Mej
	cX5aat4tEDAronCiRKOUp8G6/GW4/zfgMWXJxb5vS9Ye6Lo9j8C54k++Jvq5n3tF
	GwVPYA5jUPeyT+SphCh2cx2XaQpfLiOZ5LILFckOwYmeKhzL7+4uWILs3UsYFIid
	q03KXeh5mVho6RXe7XDIWski1lg9Uw+jpsmVjBvNcPyayrr33zd1oUCKKUe12iDo
	R3j12+WHW+YdMcFmI4ptpxAD9UeHCMR6GnLFhAYEzNl8NqVidgiErQKUpi/DH4X/
	ZUGiUDdGKJyGem7wZ2s/d4deYsxyMYQr1h/aSy54Aoaxa/7uRszI0nrg/MeitVeh
	z0PlZw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht2ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:57:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b04f29e19so15816585a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328645; x=1797933445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gy7EeJYDo5czPLHQGnt38QreDhAN8zNgNcxaQz9aK0Y=;
        b=MSxZgOgYP87GR59iuqZCEBlnkWm6Cnm9g322/QvuRXzLUAjF+oLhVOBz3QYSgtqRtX
         sTLkUb636nGZ6YWI5yG5v8hjsTZcWaMPQelWmRIkyL3ZbDczJtYcYnoN0JlPxD9i5e6C
         tRKzaT6XtiJ56e5tzfDsHGsU5qBu6EFVd5FLW2Lw13GZrWNq2uZw1voRw/Rojp1ddull
         m0OLvHLrXykeNJiCMnDsvOkXCq8SCEn+HWyl2FGy/XZumb12VhdGIB8CAJpZ5xPHmXcR
         h6zpMGDM4QUKSShF4C5p+GlZt1+AchGXj3tQNhFxD5zN/naXnJ+RMAZhb6RBfOst2oz+
         CknQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328645; x=1797933445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gy7EeJYDo5czPLHQGnt38QreDhAN8zNgNcxaQz9aK0Y=;
        b=rBgBOG40MzDt8/qkuGIqTW0TYcB3wZVpY/ABYNF7PCAkBvoge7ERcCZPlQo52Xx230
         PjmiidNhLFvOP4l17WeDTHO3uIy1p3B+R6lv6BE0wpNvFQyEfIV8ZziqyAWCTExp1AyV
         HV7Ja4n1/iH+GZ2PYKHOIeLQVOMAnCfyVDL/M5OdPJ62h+hLnvzmRuzS/7oWA3ZsobNl
         1knBeeygEyPMr2podDssNCHo+gE6czXkM8uD4PjPLQ/Qy7UTnPH5EC+n8DKMf7d5Ezu1
         uJPVxhPBQFOIv9oBLoT55bELZmQhOEXNnk9RRkVQOPm/2DTu5nCCFPKO+zpwMPbhAMSa
         H3jA==
X-Forwarded-Encrypted: i=1; AL+hErHBawrkSQdHSecI2onm0RS+evUPg95PioOzQAC6Ux3hnaE2FhSvRMV1UbK80y9pj0r7ahysj1wWecRleZO+@vger.kernel.org
X-Gm-Message-State: AB4q+uFXg1cTGMqNfgQb+iCtXNyjJjjmP2+NipsJK7YXg59Y3kj6e4Lh
	dULyYl0QGr68zx5SrVnpwl2zKWJO+fkHI1sC3wnC85rk6kzPHu36ayt90nODXUmTGLv62O6ed67
	qP16WgfhEh0l26BpCTg7dsExmB+McM/lRonLHNZsN9qnyH5ZEoG00vFqFI01MdLfDBPtq
X-Gm-Gg: AZFdTZdM5h5KckIqNlK9yvA6kY4uWxuyPOrC9vd87u6b+MBM+bECLp1F0K2yRoy5yYV
	WAsQEFW5RrYeikTBtXRJ9mtKsxrWonkBKYVRnZBcHpmOZI1ALjzINtllDaPY+1uTeCuvFCzsnwD
	fSJtBHmOvMP0UuvR5fNqdtAMvQwmdrbUclnuelytINw3PC246EH7Yq+pamcKJ1y9v9EC6rVfTJa
	YG69MOxANh3VPkYxUjaOjHorQsD76vGsIz7A1w6xFteW+lrI71pDUmyGfvrIeeSs9K7uHAQ8uZd
	WQS3cIVW6HPDtzuQOF6KfKOEEwEy++3N3SuXerj5QzlJ61OnGHDKkwIpGq5a4X06ucIRPHIw0sU
	EJcRAGMsTkLlJwcTQtxQRD/5J24/nubwUCVcipqJZ60rR5iiIEpH7KgIpmpizqoXCuxXR1Kg=
X-Received: by 2002:a05:6214:19e6:b0:91e:f3c9:1b5b with SMTP id 6a1803df08f44-924239462demr39206416d6.3.1797328645044;
        Tue, 15 Dec 2026 01:57:25 -0800 (PST)
X-Received: by 2002:a05:6214:19e6:b0:91e:f3c9:1b5b with SMTP id 6a1803df08f44-924239462demr39206096d6.3.1797328644432;
        Tue, 15 Dec 2026 01:57:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893123sm39237966b.61.2026.12.15.01.57.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:57:23 -0800 (PST)
Message-ID: <be3e6a0a-e7d3-4040-8c1f-5d2d2c8e3476@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:57:22 +0100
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add support for Seca
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
References: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
 <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>
 <2y3le6y2jhmhfmkdymu3in3qmhghggf2fjzzph73kixkhxv3z6@efwuzl6mmmag>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <2y3le6y2jhmhfmkdymu3in3qmhghggf2fjzzph73kixkhxv3z6@efwuzl6mmmag>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX1NdID0K0HlWw
 4FNlMLQlsTd+3JQEt7j/JMo1sOlB0fU7QoX9bJJLeKd4efRartnVUL2q5QYXjOUhl40UJvjL+d2
 OKeontLz0OzZTFctWLHw8ciFm9vWiKVNA19sOn4b5mAqKRJd7wMiapgO0J48R5Mveus9uHrxt+f
 bz2VXPyYBJB/SLHFn2gLtDfkQGt8/tmRuRIAYFUrd95XL5cokF3qK1pKP0hIaA/lzLprJp6gwQS
 Z+HUm3wInliolUJx8dWc7oh2LF4wLgtTRqzRkkSNrEbrsPmiiOV/5enqU/SFKn+GIYtb9EuyEt5
 jGrXNH/C9ijpebxN1avDzLKlQLNzruwJMjkfI4T/IYdSppo06fOgHx5GdaCSDrebZWoZm3vj59x
 AXinw4j+a1XLZRlOZUE6iE6DtfYPFXh/CaJA8Yxukj473CQVw+wcUcYelGslvAHdJWQeBZtaph+
 gqiTEdHG3ty6oGUl3Lg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210f05 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BNGyBUF8vYl0j8HIh1gA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: inQM2nezM27F6oYE69w5jsmW4UR3gCqx
X-Proofpoint-GUID: inQM2nezM27F6oYE69w5jsmW4UR3gCqx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX+VTTgofGMNbn
 gGNP+EDS6JwuRzVSpMIJGtWqaMWIKsKngOVR4/uA0akGwp282fW5iAJrJco1rA7UwmppCnxDTR7
 EMWJS9mEWTKzsAfljDVMDDTmZeeSrUw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150039

On 12/15/26 10:53 AM, Bartosz Golaszewski wrote:
> On Mon, Dec 14, 2026 at 04:46:01PM +0100, Konrad Dybcio wrote:
>> On 12/14/26 4:43 PM, Bartosz Golaszewski wrote:
>>> List the domains published by the Seca DSP firmware. Unlike on Nord,
>>> the second ADSP also exposes an audio_pd.
>>>
>>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>> ---
>>> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
>>> slightly less powerful cousin of the Nord SoC.
>>
>> "your cousin Nord can do so many TOPS.."
>>
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> Konrad
>>
>>> ---
>>>  drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
>>>  1 file changed, 17 insertions(+)
>>>
>>> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
>>> index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
>>> --- a/drivers/soc/qcom/qcom_pd_mapper.c
>>> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
>>> @@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
>>>  	.services = { NULL },
>>>  };
>>>  
>>> +static const struct qcom_pdm_domain_data adsp1_audio_pd = {
>>> +	.domain = "msm/adsp1/audio_pd",
>>
>> P.S. doesn't nord need this too, for all of its ADSPs?
>>
> 
> All ADSPs are there. Am I missing something? CDSPs are missing though,
> I'll send a fix.

Right, but only adsp0 has audio_pd

Konrad
