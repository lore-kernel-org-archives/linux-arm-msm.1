Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326557;
	b=w8UGPHJMvZ65SjYkNmSOTwcVoxU8M9Umknrfh1kxX/OjAn2c7jTWQhi0ABgac2YMQGQI
	 iXzSRcKBMrYFvUYuwhSqrA6geHLtHWPd+MawAOYjfO0sA14b7KuKbJazpfbbtq8TE/tWW
	 h6E3qDiLvLF7CYTBJnYU8qRh3Kx99AVaVkk+UzjHJfrigB7F6Ck0/3OsqEtOF5S/jYnA6
	 6rO9qIT61grbvROdLrU8eXewtd6l2hdRkbVg6HIfLpY20en59U+VGH6fHXjowThWMdgtx
	 mZaAgsUtsYNU0690wbseOvYz0o1d+s1ZB1qF7i5laTycXhMdhPqjj14l+Te6wZyS2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
	b=WOOgVRMbRZhaG7SFMYuSg6mB7VibdibDslL5b+jTPw9lJsTIcjW1Q3AonNkduFmicwNi
	 DbibAakKr6vTuo+bQ6fuSmMD2Zj2N8Bj9Hapqz1KMntH4NBGWbEpbvy1V/ID+neijw/KM
	 jWOA85QBzX+eR+OZUm6IbpTsBaeTYfjItR/+Tty180TySN0TPhbpCsVEvuSisBAafcIA4
	 6SgTFj/G5dlSZgLIST8xCOsV3GgXtMZ9ETcs5iAvjyNBxeIqwauu/oOGE8XNVmZyrOD2c
	 Wh0CC8zxjYAlzVa2n2l76XWvbt/0dxwApn5HcyR2bd/ALel0FuBBEUgwrsXxR30UxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1F5606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1F5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VtwYVMdg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Kpok726360
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=; b=auFXEF3h69oWH2AT
	HT2dm9twO9eiXNz+pKxWa+XWb1jOqavdhP/9RJMfxUccHzwwGlJCSrInmUmR6nbp
	IdAkz1yuQmR9itSZSzxFxbZbXYGIg3TvQmbeJVwlorRuVg0b3Qo81Dzgs0/YaapB
	gtDxS7KX/ZZ4oiMBhVN1FX3jw2CY8VuFUKNvuVAfmpbCXfKcZwn6QT9FN3Y0/mcK
	hDmTKcazOyqmiREYrNh/o1OZQFYtonFAJm542zb9xB9NSoxyKa7UskNk8OZw9UwS
	4PN27ji+GbUxS0VpXa1Fn0d5gAc0wslbUE8uz+huAR1PFqMinBL5xtd+M3mvHGoo
	jO9P4w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsusp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e7acf45aso8486416d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326555; x=1797931355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=VtwYVMdgsuKiaJouRY5y6VWUA6+k1m33Toe3MTtSZkdSJdR54ayMjV+IFN5F4ewJtU
         BIeL3pj62LnAlJA49tYdPTPBGPGfHnHHYw8YblMh3alqkDxGF+on993LoELjBoaaF1/g
         O49vJ99bLfXYmLe5VidJk7yCrJdanJ0zX7BeNZjSzz7x3h7shE6aNyfolzyc7H7BS1pE
         gHfpz9NczwrtdOJHSSiZqJqArsIt+cIVMddA0RvW6br+qFV+EppOaos1uvnN7f36YuKf
         IRWcd+c8IXg4Kn/DaxJ8YJZwhBnlLlV6tGttaCdjar1zDf1glmz1QinkhkkXY9Ic2q73
         vXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326555; x=1797931355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=HHjUtbkIm6+P+XzLRLjGVheOea24PNEBsJk5p5V8zfBKUmpjAyikmGctCkhj12No9D
         JrENzLAeKmDlqCZfU3KaSHGigHqJeT2/rCtJXNSdrXxAKmkXrnTIGcWQqLdFFjA6hGy4
         Y76IH7JLIfGYRT6d3YzIt1p2GHkIbnsFje5+/bIDCq08pBbFa0+/nIDjHP0H9txbbpmC
         pYaFxbQT2uQENTlQ5IUhvBqGGTcyVj8ZDLZvMWKOPU+kW+z+P29qOFsza7nwP3CXA/aN
         hFxi6WyRXXqMP0/ZXGPOdkGtUVY0qPSx80oMwrWSae9hNjxuRvqn0CtoofiVmRLBDed5
         PcMw==
X-Forwarded-Encrypted: i=1; AL+hErHwkIlaMW9Hg5rzEk6h1sk7qIsw+nEtg/S8rb8BbLoMicbBuWfcdX/9uZ8AbZ5xror4bR2cHf8f7Rlluein@vger.kernel.org
X-Gm-Message-State: AB4q+uFVV3Oo/JGO9IDmsYbJwDMNsM51RM3t344lfbCvEhUsfUhAKrd8
	rsaePK1CdXLAvjZkB0zVXQ9LxQFeC+EOljnHPFu8onYpX85rrxww1lGOqzz0L0ORA6onXIu7ENe
	KxWXL3/kCspVtblHwan41U9bFI9QxNb7/4eq66iKQnoLUtMToY6dFM89+OVZCZR5KnJgx
X-Gm-Gg: AZFdTZdacpMSv0QSqttu0DsCNQNhDHqEF5iAPscLiprXpf04SXdzrptaNU5oXHNBdgP
	iqu5fjmo9HMA5M1vj03z1ky43mAlfF/pTG9RYwU9nhmJxzWD/KVGNw+WEh9+UVUAo7dFXFArYQF
	J7YFS4iTDK4xAePvU9k9BsHuoHGtUrbhVcyjoAYHb8vXj0RrrP3A0LePM79JvbMLnw+aiFmCJ6d
	w69/xtHfxLUeS5LmcuKv58BNBk3ZKeASUScmidR7KfqqpvH/jy3Fk+Qn1zQS1K+x6rh9QxwiDA4
	W4IHOvt6fkJV+MFYehmZtExhDuOKwCsrx/kkle9QxrmiSbFlKix3nuumu4nrDUhQLlUwUP3U0zx
	6tjjg2E6YOXNiI4EutGfWLOouZuWABnOmOHr+DlblRFYCXnaVnBPO9Jq9G98UAbsp7V0xF6pndy
	rS6+qiT1wfIvqOL8Oc9rg6zNe+xbFc2qv86Q==
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109656d6.21.1797326554983;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109286d6.21.1797326554396;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a3f197sm6728776d6.27.2026.12.15.01.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <7dc23e92-32cb-409b-95b5-47148d5f7efc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:22:26 +0800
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lee Jones
 <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4eZMbza+SpHh
 g3jPHQHSLKahfDE2x+z41YGGUqBWjCoofEifmQ3UhALdUftvGO2WtyBvntWuDLnUgzDxOYDP3TE
 VwZ48eonGMo67JxCmQC58O0tee2Wn98IkBrJS8nodNjbMbQf51YNoMQeQiKlFcL0LrOFfezphih
 qYxrXIVdyGirVUpQr6tL2TUADZ9yUjAnIpLR6GGvzrtL/FbIx0UuWHXjpfiGwSxEtqpF4mGMcbw
 P0M7im7RbNHaTgwNHhOA/aMUZ2vBZjz1aPnPEYXAlDQHZcpv/Ouqf/q+WVu8g8Nc9LbdPwCihYJ
 0rDuV18HKe3UAORnZBt5VKODGrN8bsiigXE7QjgW4rAlWbGLvo2eV9/jy+q6aZciiSgt56fxzYa
 RV0z62v9qEJDEOX4GnIjjtQaUmZ+o1QyuUCszqTQs5lTqw68enf2DC8LdE93osUDM7mKIKdjYLC
 PI5lRtPr7qKxgeByXsA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2106db cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=SgoanK2AN2gc5uhRNOcA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 4xgaHYnTtFaBsbIaGfQtLQSU3YZKRGzS
X-Proofpoint-GUID: 4xgaHYnTtFaBsbIaGfQtLQSU3YZKRGzS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX27J+T7NjZ9qa
 f21Mu6EDkxtyjUKLrXwyOqIibn0MLKGueNPWKxVyqG32LI7WxgQQV18qciBcs8iL7uQ9vFDeC9i
 Xe9pcjhhFRN3TPFith3ALL0xTNGF9R0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037


Hi Konrad,
On 12/11/2026 10:18 PM, Konrad Dybcio wrote:
> On 11/5/26 12:10 PM, Wenmeng Liu wrote:
>> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
>> CCI I2C ports are routed to the CCU, and the CCU output mux must select
>> the CCI before it can be used.
> 
> I think it would be useful to explain what a CCU is here
> 
> Konrad

Sure, I will add to the cover letter.

Thanks,
Wenmeng
