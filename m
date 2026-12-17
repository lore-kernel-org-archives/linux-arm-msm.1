Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502788;
	b=WzgbsX/wklS1/DpCuZxKab+SFVVcQIzn1NUd7agncLJ9S7XZAU8FlwVgiA/YtHEpgefz
	 DEFUzYT7GqdXRnjoLbJOc2vTqLG4MlZcJpAB/xsNztFvkCgkonluU3JZY6JIonemEC3EL
	 IsEeSC29kvRa9+RQyEnc6bTk5u65LCM1IIsgxTVCKHJ2R7uv9iTRmyk9qjPZ1ybEsjMKj
	 EbkojZYVcBDZsVz9RQ+f9zRrO4CaAt+i9YLZammIqvoq+pjvpLIbqzS1op4EXsAwYP6hR
	 oe8IQ0gs4erYcEaTVsTvk5ffEGGpXpoQeDMDJe0ON8zikJXMIcgfQkTPm+ssXUtnpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
	b=L4bQFRZQFEaW8A8k4OUPxY3QEB6hCIOiax2ypihqu8RCSK6/bX15c/IGuSg/K7naSyoy
	 7lFuCaYvy3zxScJCnouTcYmHEw7CvNc+Bq5WO+8povBIgmUYORCyPjZO1hSirDvc8Srke
	 wuxEEfIEsKH0fapP1NMyUXlrYpRyOLiPu0IIxgVMGp6dU6Bx6CohqQ+sp3TCT6jWxAr5X
	 Sjzk2nRkwS7tIEPphc/RVrfWEy9iyNUd7+rpkaKWf/FdV6N1pRXiMEfVYftwekamU0kh0
	 zBSInB9tdOgVJYjb8dGvix3xybhaPJoH8AoJlg/NPGBT9c23ZOFYEVci8MgOMArLIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jh0hWz8Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ecOq040i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9EC606A689
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9EC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jh0hWz8Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ecOq040i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iWfq3860302
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=; b=jh0hWz8ZGsz3gOup
	znQMavbFLQSnlTqQ22Txc1qOy4FIFEvtA4poJXa9zOzyqtQnkSk9bPxfoF2Wv+Tu
	yhn3ScE+AJE21d9AwCqFzMESpAazaoEGlrxUXeOgeendIhqPiExsbVtrX3dVTliN
	2gvqpxq00JlQ0k0UspYjDWCPI37WHxcGVcCn4LzxXDT4Cxus2B2Tt1xUO1JHQuBq
	lxBo4wMkf4TjMnRo9UonSgNkXcyKVcXsGH3QXns/uTLEHpehzUoD8chSfc+ZSjG/
	A39hM+t/CWzwWHoJKq0UI0LGJynbowktbQu/RJCdBgK5HfIvRR9dpTBGHu/tBIDX
	UySyrA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce85bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac84f7b7so1627301cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502786; x=1798107586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
        b=ecOq040iyQBURM8c9RHSD+MdvXXXeL+eobRcMLx/iESmsNFD8Le3PMEZu0117ZcFAf
         BXiSKks77B/w5cu0RSyaCmZKZGbJQyituTt3h46iNXEuuE689tVSlqNM9fwJI9KKbBSU
         WMZO0MPUwUNI14rGoGekNGgMTHxeGowAHl0xzodOOvSL8jvVv8s9NSx6gaULefrMnBoC
         NnGZckDIgAbZNjy78AyycRIJh5g9rJjIgFQl0Na2PQMydEozg6QjzgKo8CocZmKp7qs3
         KmDgoNvjXZkPP1tWcXQYU/hnomPEUBa/rZ4NRMlvODMVzDz+KkGdRkzR1NKxkRT1j/Ta
         bGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502786; x=1798107586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBr9yL6Tr/ErMbkSOQ1/5DkkhoK37eXg1flpQ48qk6c=;
        b=KBW2kKDaGC1TdajwlAo3cDqijhAKfjSktiC9FNKcwVj7Z6eQj9Z8rg31VJJL/p9FSu
         BJiUaFEBlGMpPPt4tETzrhPueYWTgjqmgtoAnQWn6b5yJcjAXMmiaDrbu0bNsMWBwNR1
         Tsb8rbEGrNHirfSWf2o+bu66uy9BWB7bfhZ7+UCXhem65hMEDY6xwW+Hw+4MdysBbkZy
         fFxvunaWEa6P19CnOtU1b3FADmLqhGmT9zW1qj+A4LYOpNAPAN8yxfxigQQhwOYNNU5j
         6x1fFrro34oQVBuwY1TWHUNF6A0Ead/F7Rg4ex7XHTD9eGagQDdG0DoLIjkW4UjqNeEl
         4YbQ==
X-Forwarded-Encrypted: i=1; AL+hErF3pnRsqRL9nhU8wa4y1z6wBm17kjrzDuRuvkZ1ovTTJMmpwm4AsKukYSA3sT0xAeo63deREuy2KgqFcNpn@vger.kernel.org
X-Gm-Message-State: AB4q+uEfUYA8wR72SBai9U0XozUmL4jv/KqjzpSu4VVinGv5h7VCY5tT
	Ap4wRx5zIsUZkZsWI/3Xg3JDvVCEuNc2Moz4uwBkFOUn2sKRVRn9Hed6WHJ0XziwxA4FbpCWba9
	6qYs/Ubp0xVGlrPOUuZJty1p5FC2IpneA7b1PX18fndEsTFMA+W2A6NErFvAt7wq2i8f5
X-Gm-Gg: AZFdTZfKePVtys7K6MlU25l7BtMwrCdRTF4xbDuVMpf1eljla1P9srd0t52tyhIquvG
	E10Pyn86U+oV133CXHlhTxGYpbQAT7RMUId3zm0Z713xvhoNsrVbK2ESBuMo9Sjvpw+7et3XAiz
	ZLdfLd4kG0cT3i5YWIeebYzdHrciqzEa+LFSj3Ka2qHIBhQdknRc4PxpwAd576PEa7/4xe/qps1
	wfQpyKfav5eh+vm5nfVfmwX1fym7EY13zZB05NVobmukmUXh9akaWhS9p/h6c4YBi4HpF1U/tNk
	ELU2jR/rAH69Z2p8emdCjZjULq6FrzQNy2spk1EvhGbvzhgO0j88a8HU/snmKQF9D9jB5wMeijx
	pPk0n3Od3wEGGsQbeFmT8To5WEiIRC+eZqzvI5BnfcL4IyWlNm4uOoAdLcR/myGeRypIKl/1qB2
	kkktZINw==
X-Received: by 2002:a05:622b:308:b0:560:52f3:488a with SMTP id d75a77b69052e-56052f36336mr15698911cf.4.1797502785811;
        Thu, 17 Dec 2026 02:19:45 -0800 (PST)
X-Received: by 2002:a05:622b:308:b0:560:52f3:488a with SMTP id d75a77b69052e-56052f36336mr15698541cf.4.1797502785276;
        Thu, 17 Dec 2026 02:19:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm160859266b.5.2026.12.17.02.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:19:44 -0800 (PST)
Message-ID: <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:19:42 +0100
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
Subject: Re: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b742 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=pGLkceISAAAA:8 a=pm3m0HoLrGt0j4knT8gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: SoT5LfgPi4fFo_6eY1O9KBTy8Rn3JGnk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwXm8kIXlJ7El
 2PfDqpRUuXoIRvUwGtSgAfHqem45vaYwb9XuU/q5ft6Y9iPBP678MU4QbkM8ckOmjs0ZTDsOxgY
 uXf0BS4vu1g2p3j7Pggu+pcqIov95M4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwCTun9D52MBp
 lfeaJgfe6DPv6ZCPo62vjmlRtR/qO2ICd6kX4QJYiB10Q3LX7awT4VyQafqi3023pcZ+uP3/+ei
 szriVZVGX361FaxVQ0TcipPv9MfZrRZJahB36hZLu1Iv0iqmxSGwjElTMCzft86r0cjETW6wRWV
 sBBl2V/eXzhOALv2wFhSu8PJ2eo4kHYBprzbzq63GyeQpFH2pZ2k0OWoKU4Kzqu7w7YjdApK1UB
 Ps8YJprrtrQZf4kRAry2m8Tq1I89Ws291LeA1IFcUlQaNb3iS5k1bdD7+Vs2Z5OC7iF9lWZs/yH
 rrqcd9Vu0eSOZ72wS2QnVLGY+D0phHrgGAuTvuppgfwAaIsSt4u2DaxBH2dcV0DcWZIW9Hatjyz
 ztlwv1De4QMa73GOuzLRx/WuTKJcThRcON4BQ/qYQGXNZA+Fuw3/e+mIl3BwcPE+nXo/gzlQ1x6
 H2uZc8k565mN0y7DSow==
X-Proofpoint-GUID: SoT5LfgPi4fFo_6eY1O9KBTy8Rn3JGnk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On 12/17/26 7:45 AM, Vladislav Poplavskiy wrote:
> A Xiaomi Pad 6 can wait for VBUS instead of powering a USB-C hub. On
> the PM8150B, all eight zero reads of SNK_STATUS came after CC_ATTACHED
> was set but before debounce completed. The upstream driver interprets
> zero as default Rp and reports a source to TCPM.
> 
> Report both CC pins open until TYPEC_DEBOUNCE_DONE is set. The tablet
> powered the hub on all four attempts, and all 18 SNK_STATUS reads with
> the powered HDMI hub showed a valid Rp.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Please check out the sashiko findings:

https://sashiko.dev/#/patchset/20261217064531.71725-1-vladislav.poplavskiy2004%40gmail.com

Konrad
