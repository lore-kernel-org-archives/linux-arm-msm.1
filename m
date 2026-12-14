Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238990;
	b=NUczc7bRQN74uu1GLA/YXpICcu5BOkL2IsX3gieoA6mcwWOQmTdOFEPjHALXDT+lDr6p
	 b7K6zVAE77OzjCc8Bg26nxUm0mKUYo+eIvHtmaXL3atbmyGYofJIJJ8d+dZsafvOEvOkD
	 3nX3X28VRPNuqngoraLDGWAFWX6WCOvex/1KSd8I+np0QZ3Uj0Asg6GQdI+wgAYw9Q6ni
	 Wi2+dKPzhnrsUft3uqWaZ3HpYUKP/2a0NQkeR/JJD/1a33oTg66k0/PXaPjTyQ8jOgC58
	 6L9ZNVlywu3bX/OX1eaLyCDyvxmIS2ixqaHaL/VkocK2z1O2z58rcXvpjeckqZWxQ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
	b=Aqd70tYNv5Q4ktumXfqb+BXsWxu9DswAeikisBmkmbEJ9SjvvHlHKG0BwDBrur5+LLAm
	 qvuu0wAJciykUKiAzJk3iA+SIOV8qdfdLlGnfXwDW75Vbjg2I7EKnu4Oz+h0tT3pl2ZFm
	 juBYgm94lWQcQB3U5PwAmqLA3vE3s/lSWkYRP23T7SkhjFPI3NJHeCsMxZ3bKoxXHdaqF
	 0am4z0Jdw3/l2vb+xd1SerxQeJuj9aF0SCIWR2o1YfdTsCmEpReEkCtvGTtRuUICs89hi
	 wt8PAyQjqu8Ud7PxwDmolvcNyeWDAen3MO4HCTtwGp/7iGTr/VLytq7MjM0J3if0mJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9281D606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9281D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oLW93893110
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=; b=IV4VnCIp+ueBQiDp
	Wq+yMO0BMz4Fz5yUEN+CYMrjoIL5sQc6Qokd2E2kkq05zfcdzihwyIrcjUMWExEv
	EZmtr2YCee8HWUhBgrZ8nEhD0JD7AXHhsS7EtXtZEWBF6TkdqyfTEIuMzYrc2eVb
	B3LdDEibb3YdR9Gtl/Hu0hAlrmhR88QRlKX6Wsl3lC/eG80J+SSAX/bc2wUqqkqS
	Y1hsPCowXS9o91Rd1W4ExI3sQMePBF0fIDpPwAnokjqDE48wm/sGR2VVvPtM57ZC
	LllXoiBi7iJfHNHN0tX5OOeovw/k7i5qPxhjyDG0gmO1XLXf5N2Ye6dZ9BOT8oz7
	fVIy/Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g1mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:03:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4891291cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238988; x=1797843788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=NOV1W7WkLxa3AerXJXaiEsY+n2bS1gSzGe5PuwmQicJq7w4KKtOCMORyc1deKycy4w
         6azdDR6wBR7yxPHbRnDk0mG2uQqFofCJOi/hs6hTsFw7pko2GFmxbJStzKA3zBYP4iWK
         dBB/Pv2LHAJ7G8A0+S+vUBEe3Zw71Nd6j5zKUq8ZYVCetYZZdaLNuFfnhhGFI/q9Lo/L
         5JREX2a5i1ato4pKHLdX9/tuv/5uAmh44JwYlk1GT795QORa+/ZMJdwXc+MOVcD+E8mv
         iezhWRm+w61pYO4SutTlTblNDcjLQrTnck88b9EAuUg1zYcU2GtTgEonhe5S51kpWBWg
         Di3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238988; x=1797843788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=Iy/d7uGH+4qXEcfCCQBWz1HFCbXnVIzM15crgP/ekqH/LRYh+od6oRF8AeSiFRyG84
         pJKVcpALrK6FmzmGXKzdqkgOUuYit9FA/Nhbp+HpkVZt6YbiZp/zbeXSsspqAPheNqFf
         qTG9RlA6Ow2VwutXjt8u6Tp3zNuWJEOlXMyHpy/AQk9oP7qGsKi7RvhN8NRb1R25XLxw
         ghgaZ+8bmGhMtpsLC2XwmRYd1KrrCipF2HiVAYheSTLdIqfpP6hd1v06u37HdLmTHyDk
         WiyyY8MPrJtWNjam1g8JYF9FGi6fZZji8O/iM07lCJAqDSlv/uhxGegObSxuY8TwNviT
         rw2w==
X-Forwarded-Encrypted: i=1; AL+hErGs55BfsKPAUBxZEv7Hg/KmC1m55ZM3+wMG9pOtroMqdCTXUyqAgPKPGofWuP0feZ/knRFhjhKBqomj9MTP@vger.kernel.org
X-Gm-Message-State: APuU4Z+hNAlJqCSEMhIfoEvM4KCjpM5kwxJ0DjTR9sfnKTYimh0jnP2B
	HTm9eET5EsfCDSuByDrlOsalKxmauK8EsZJS7ISarenRjUCoffNKYHVALTGEzzX5sxjR3/M2ZC9
	6eIeWPLYaUS1zxFmlFWP0Ihw0VKu6CFWqSBjZ2RHMRFAwdeJl36tRPhEpUvM5mA9cBZbl
X-Gm-Gg: AZFdTZe3K5NGgJmCTHClDltd9nR1Z4TzNLv6G0dOHRCdUOjXxNwSi4z41qgJcuskUoJ
	eb+aDOwvjn8lxqKNO041JApngKQ69JYZ54WsuuupzRgC4pDKGYT+3vm5djE/sIbnYT49gfvxB5i
	BG/SA05IPYFEge6Fulmn1ycgFGG/UZVBLCDCg8AMD87aSBzVOxANmJVpwcc9eLud5xQ9cJz2d//
	SsrBr6RwqZ8yP8reCDe5bMiws34AekHlyzd1n7Og4OcjIKss5kSmfdioS06aMEpeYzYPh+VlwLd
	Rms2fuSlwjFnMWytq3gz7o3lWlbml+Mj7RxQDpkN1fwqM44M+2BDrXXwPwyj79Y8OaQMds7O0nO
	GbNROUSJWXT/HTH2wUwAMPNNu0yBt1jHtwkk/6fffW9xgsyjWXskLUfY27zg9h5GokLWkdrU=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530501cf.1.1797238987886;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530051cf.1.1797238987479;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm150353066b.38.2026.12.14.01.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:03:04 +0100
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: bod@kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fb0cc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=IXGdgDJHzA2u6TacE2MA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 1n88P77MAux5eaqZ8PPAPD9-wi0wV785
X-Proofpoint-GUID: 1n88P77MAux5eaqZ8PPAPD9-wi0wV785
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNCBTYWx0ZWRfX20EIBACPcizP
 OFuFQuwfZLhpsRDJfFO1f6gm0yUTe5p9osdJNIJSadg7/BBeKdN3jMyYpz+p95R1oNr75ZdY5Cn
 4p0reun0s9JblvI5pH0u+qb+/mv8tLfq/xkC02/W9lT9REckhNRkf60CwokZM1cxz+z7V/IXmwZ
 LjUsXnpYmaMy6HvkyWXWs+SuQnvChOf71Bv3QOpQ6IMYM1QNwXud6QAXDg8XImB2qbAg1wMQm9k
 8myNqZS85aTWwgjoKxn6gDnhiRA1dEyYEprPEALq4jM8JlfMQRV9JoZLo2xNIFUg3LVPhLU62Ls
 ouWAp06Sv4uI05k7gt5TWSWd46jZjNQ6Tf7Zqx/cic22MJU9YiNwRNDfuZ6d+dVsmMeNJ9dzvcI
 RtCqF8qYII/dFvWdGhEFiMNSgJv1IcbVd4Uc+iBb5nVJCQe3t1hqMG3TiijPcx59BIH6yHAVzaa
 acEI1CJ/vZqXySMdhJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNCBTYWx0ZWRfXyrmdwQf38Wps
 Hxgw+RS4qLanQIH0ANk+rl3DrqHdGS5xDTeqZ3wNNztjN1z3d9c8W9zuszB3BRUxOdHQNkmxX8j
 Dqy2RYUiIUdZvIPjlmUCq0L6WukwCuk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140034

On 12/13/26 6:11 PM, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.

https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a7@oss.qualcomm.com/

I would still like to get an answer here.. it smells fishy that we
would have ever needed the cont buffer support in the first place

Konrad
