Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797154241;
	b=uso3VsSNRcQE+BTP/Gzqmw3NgWP7qIhhARlxRieyG4A7Xttr8XiOZc0XZW+ZeQzeIZJj
	 z+qCdZAwdpp/cZJUGcDpve3VIBFg2LgQhXAV+V/Nv60BMJZCgDwHRTehIw13Jy7fc6Oj0
	 pukk0Rwtt77WbhhmJ38szMHGcSKt1o/+7k+9ZiWKeON0f+18EeWhOPj/1hmq+dYAIYfWm
	 zghevldzEcG0EIL7sR38FzDRKJAxc8RGHCr9vOUruBu986hnuOKdaHh766lCowunrvnvP
	 PKGRpL2sDH1mATl7j2sDOUzDPDFaGGbrTZGLY05B6QJGGtX3Z3TTIZFWLO4TIJ2AF8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
	b=F1EFFD0wcRNi+JsHHGW0TM941vKT0nVixBEw35DJC5CEZGNO14qiGfUQ0YjWvOn6RCRF
	 qJwSSiQTR5/MWgXe8RC0pTZFbGx3PUi5m+yPRMnNNAFc+7XVgN/OHHHeA4kjTgYWhF5m0
	 1d3nrjWU/AEJh7Ayqmo7Gys59vILlLDtT04S5htuu5senEecU/pbRG2ATDt+fMZogOEdT
	 HeHVIMgPUG/XrfFDO6YfI2C1xnL+0t6rSmEG1bDwqEP2OAdUllUh3gAZOLMIh3YdrnGa1
	 9A/A/quKvNi+pZVHkOLtQsDU1fertn/npu4J1tgEfciU/S8iPKThA8vTwPsMCwsDKGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C023606A32C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 09:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C023606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIb9GU4141843
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=; b=CtB4FEUlAN0EAtes
	Ig3iDoqL9qag/9/lzQ1WuZgd4Kd15UQk2yEcpWt01QmPqDI4RwUY3Hcc5FTaNyy5
	gfSp4NscqslrGmNbIpi2jRuODaDsR5+suTsu+bcXWQX+azGLJs3dEXie1+aTSKWO
	vYu+mT16KtUwQeOhUWmx83LQXkUkAkXMogmv3dxylLB1WCad+TQP9Iq6+QTWYWUl
	qX6TS+ix+58ttByc6MlJZTYHVek3FLvN0dzCLPB8UxLXV2VIJG2c1irJ8TEXZCrV
	9nPgtUr/+iiFwb1GBS3/7AdiwM1iRXGq2sX/JTjpozzWXDpK322y6PWB3gh8iEsA
	+2nTIQ==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32cj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so3184647b6e.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:30:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154239; cv=none;
        d=google.com; s=arc-20260327;
        b=X41j8e3EYLzNW/DPd55nqCuLN5f4qyvsA7zIe00K+50M9cG7t0NHikCmR9eHel3qiS
         qaqacNwKJnH3/amUxVo4JSFcbKedFnHyLxFsztwxFZKeopzsu2BS2iQvw1E3SH0twlgi
         KBftChF/pyyJ8wgczr4WudkZj9pYkqeeuvbb3o9XOiWSvx9OQJkZPS0ek702pjhNdOMo
         +OW4LX7nNkciQalm1fRjVSq6uPd8iixiBNuIIxy2CiJo/s3qn67TmfiRMsW8WI6UGsMG
         eTEGNjLACrMBo38GrYTa2KOhaMdbSRKtsY7KKU+TogBJ/4fMeOwo8fz8fRLbtG2Jw5oH
         76xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        fh=SJN059N6MlXV2MEiA8pD+048JGwz+QDrOGDEvW2eCKs=;
        b=WWFlsa8HSpoc5QXW14HrqLu0rayccmiQzqEjC1IosrMr5ub+fcLthM4KMb90tqXQ9c
         kfkbfvf2TEWtIO/SJIb4fsOZBd7wk77zL+vvvkuNKKXFr7s0BMAaTlnB7aWJswR0KJEc
         c5ux9fAzHMdpO5IsUbpUMB0Z+j0+oLx7bljQbFyd1hq5/0/q1e2JyW8JwcKzRSl2mtb7
         xH2blZk9XzMxrwRO8eGu3Lv5Wt2Dv4J0mA5pTzjiVyq4P8H+oXlSFjxyWo1QQVfUNOyu
         5DXhrv04TQ/9eq5X3AY9ynUXFcCFnPvRRme+YNq9CRgxeeXBuz3ZgAjAEY0HXdHn64FU
         1GAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797154239; x=1797759039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=krdXZZAbPwbVv9zuB5A1IQCL9bL0WdysAPBbHoDRfBtQZaULtbbNcVyeOpRxggqRua
         7uaUDaVoDZKOlTTyJvkEv6nRrg7L1Lomm0f7kSBoED8NSnoRFCBU529FMsfoP2C2Hqhi
         6S6T3LyD15VijbleOqWZSC18dBDlwD9B3Uvp2z1psOE+n57vYyfUvz5SfkM6UuCDT9RW
         w1Kofr8akwwgY499UaJSKmGfrWNjlgZaQq08EAiVWKe7K/OFsKBht0N810hvE2gpu+jX
         qc5qFGw6VyrkzgpWwgtMYvXsfvSDIaumarkR331GPQzo/lcrsC5mfGfHf/CLyL8Kpume
         fAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154239; x=1797759039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=SGPerI/p/wCAP9JJ5B+/iSVfTF2dLy4Z1kTafkIsxwSwOWxybwQD0Lr20qxPCSFHgC
         qTYZ2pdLe5V0SyNvxy/TgRkX5zCCDb56LZ7yq6tw+VC11wVsQHyxv7X9lKRvzGacDiZr
         JtD8oQDzWaHUkuomdRjdE83rjpChVFDd34YElAg6e7sHOIIQAQeE61BxnYziu6D7zPxm
         juiu+uEXCrm2GkoWhVZUhwQ+IFPBAbUnl/m+m7hGwprwH/12IDUnnYGPmomoCXsCFGFV
         dHRNrAT6cVoxCEbv9qKTrsU6+k7FY4ZhVtVcDsnlANekwtIvunILdCRqaODH4x13UNbY
         SxZQ==
X-Forwarded-Encrypted: i=1; AL+hErHHavS0P35h6lWYEgY+Qomgqd6zfoL6AgsvBdPIi1z68rZhLH0Ja/FCeGE5JEXngCCgygmJLXxAvrovoKRE@vger.kernel.org
X-Gm-Message-State: APuU4Z+pmqTQe01KfHfT5dr8I5kgbySdT0YH651rZABCrDGx4XAl/Z7P
	UxkRlrs9ipDdzTGpfv0MbhBAUX0nmS+etBPG8Y/IfSvqynD8Kan+SvAfPQR037oXBO323jc1QAn
	shzEmLEmokJe6JzH1zxzvKognYD8oxcwXpngi7svSpR6sVlzRxA5T7wuL3/14lDkZD535tiJWTH
	GzgBsxLfFWTzMG2PSuNkw/QLuKoB30T6TjlaFQc2/RGRo=
X-Gm-Gg: AZFdTZfeZnjghoMbJMUQcneHVR+f5yJWkxnAa59Zyo7h0PywJFHijv2GA6azjUh827N
	H59DEhKS0dW0o46VzDA+XEhAQafV194g5BFIipuQi211qT3a9s10sdWPttwmTdwD2eVojiC0XSS
	JY3wqnnPaKK3517TIwqlLxN+BL6URzrp4ia1GU+DJ4ouO+FuDXBCGrjjX0aEmE9rvFAElbW/+WS
	85DUwOdsJS1t+8jdHs4owArFnNlM3gS+ZaqGodVCYt2niK/d9g2nBLje2bEdzGICwA+pRTNa7Ek
	LMM85VLBNgiaIf6vqBX5D2XiBWkLH5hySLb9Itk=
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id 5614622812f47-57fedd1e135mr4161548b6e.66.1797154238786;
        Sun, 13 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id
 5614622812f47-57fedd1e135mr4161527b6e.66.1797154238404; Sun, 13 Dec 2026
 01:30:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz> <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
In-Reply-To: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 10:30:26 +0100
X-Gm-Features: Aa3M54p14iLGLXklkgv0xuNpdKSb6_Wt6tvPpffz-Pzl8Wlyk3BhpxNo3QNGoyA
Message-ID: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: David Heidelberg <david@ixit.cz>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Allan Siriani <allan@fatecpompeia.edu.br>,
        phone-devel <phone-devel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ATuBmGsMIUeCedwio9T68I73BwGGbshs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfX8+VzeQqoo2b3
 2yToRSfwjzjxUid5AiGNF4+G44DV6cRgbQueWn3ym09zBkHtpJmUlNbEL1nXx6GejNlXs6zJjX/
 5GkWF7zB9A61glVGLDMRDpf2EeGcpZ9YnRCOf/NMejVjwI+OHr/brK7DUM2ySn9rBzmQ5qLzpo3
 hRaokwNGBZJQzZhTq3RK+tuZygBbCSw1gtwliQeVWp8WiMpUSrCLI92+LmwjzeFps4R1+LQgsF7
 aXM1PAxFCzdV4BSHbOm57krcjryPso3xuHMwf2T3BELJ/3JM7w6VknSrd4TTn7PyQ2GmBmC6Bmc
 dpTweKMx42vef1SptSBbXbh3FFAIi+ajIVExRxxzT0BT2Qgerah9r9Ae4Sb8o/KtOeeKMaaYucd
 fw6X7WdsDwRQFpuMzEZuH0trj5IXDTMEEOWSUnaWeSaLF247YK128epaK9xwzSMAXgYdSYlDIcT
 ogZP4D2gFQHU9IjUvjQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e65bf cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=R-VElGCreOk-GbRkLUYA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfXwhW9x2R9S9Pi
 wigzJcNEoD5qtibzgEX2RXSLZptdln2fpSS7lpshYqFNQeDA4OZAkBckHtLPN8R+4zUK2J22Pru
 dUbuSN4C5rOSXMkYKDZf5x43tdXfHio=
X-Proofpoint-ORIG-GUID: ATuBmGsMIUeCedwio9T68I73BwGGbshs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130037

Hi,

On Sun, Dec 13, 2026 at 2:16=E2=80=AFAM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 12/12/2026 16:41, David Heidelberg wrote:
> >> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
> >> device nodes")
> >> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
> >> Link: https://lore.kernel.org/all/20261104202313.72494-2-
> >> allan@fatecpompeia.edu.br/
> >> ---
> >> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > Hi Loic,
> >
> > I'm afraid this commit made a slideshow from imx519 and imx363
> > (downstream code, thou still, not shiny ccs driver yet =F0=9F=99=82 ).
> >
> > --- LLM measurement and reasoning below ---
>
> Too much LLMing already not enough animal humps problem. Simple
> reversion is the wrong thing to do.
>
> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>
> - Check the DT for the presence of iommu
> - Set flag if missing
> - Use contig ops if missing
> - Else use previous method

I found this nice/long thread, I think this matches what we want to
achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba=
164f7132c@gmail.com/

Regards,
Loic
