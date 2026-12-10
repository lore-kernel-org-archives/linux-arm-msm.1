Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901634;
	b=47JIGjBEMlf6yZfA4D+na3ITQ5VNq9JMp7UtogEeSkBhXJWWx9ET4A/cpXn7W/4lnMkZ
	 vLpn44KGTocOaDUyZHV2PzGtkMWdily3K9vb5wE1U7MCcPF/eksgVo9Nqg3mfOOnc+RAG
	 gGmJH35x5tLXLPVQqGNa2SrRN15u+zYsiAMB46p1AIjQzW2Zl6269oV79KJ/gaYUtAIoM
	 SNJd0/mMsn1rS5vFSwZ/YYGGDAmgwApARfoBIYzIclHBu7Jg+TN55uUaSD0eH+lSekevA
	 TgIXxpFGy1SoTd8wumCxSKxpQNqkitH3qyo736P2TSQJ8qRH9IZ7zF7rEQbolMuZQdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
	b=NGvEJcoO2AMzf38rJ2p1qgo+rLejk3n1qhcEiQc3eIIOXBGJoaAUlxFhpXiIykniEqwN
	 5czyfRxhTBCayCJLFllMu3SqaiyXBieC4wBiQOEd0oRGpyIss9fXm7orQuQx5onJDN7LQ
	 XywSFqHtn4faHLNgnJoUOWjYTqEf7caYcg9R4cuXkCKkmzpdY6z98zGxFJ35G6hn7XviH
	 g3urqDbKJ/gIZRXMy1oUDJIDAIIyFLbyjbgNjTzrWbSK3sbdgul80rOHB81bHMIj8y1fH
	 fDJrY0/CZKLlC2CaYv+TO1Y5Zo8w6ZZBUFN9I6oh3PXV+hTTvvOirVLdslfsKKlkZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8FE606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8FE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJOO62667847
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=; b=UIgGEFLibYRjr8bW
	pQHV8bgXGznC7rYiOr0+QFiWTgUyET+7Epshtpl4+mDzg5JMIookK3xXIy1Bg/D/
	+IQD2CuobP6dwUgEPhjTJlpFG6F+Z0wxAm8qZzYvyLjEyFVu+YYH5Z3o7r1qKR3u
	4WZGa4wonJwn7ZyC4Juux/Sn6IN0+VyrWhLkni1MtXkz22Q7ZrDHxEVCBy8FP9LS
	O9HEiiVG8S/OPiTLLk7yX4YVy5kY/BB7n5b4fMBZekjCkJEjfaKY1XmILoubETF0
	fNSmrfVP+E3Oc2a73AE2GO7E2UcG3nw9jHFeeM4veZf0jM65fBDm5581aemkHEe7
	m9tpxA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s06ev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:20:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so3987541cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901632; x=1797506432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=VAZlzvlPdsR+GZNES+zwMowjnFHjumZWU7EWvgg2s8Ul1wJa8huhyKW0Btp8decMng
         YtR5cKpkRRVVeK5qBovmOorDTHegjMhRCOB93eha1b4MXdUUWxmPT0cxlBTb9cZTjcz2
         MN2tx1WGH0vNapLendp7QGgKiA94yxitfjUNnIjL4OVDP5/hf5LNy/DWOUkJdNWGx8GV
         fWXjjeD9ZeTyA1qw08fpvy6g7Cg8RFkIYIkMvtU+w3fesxNNRpr8Dq+/TQlJs6EvM+bX
         RkhCD1BZ7l4dRTXuOSwifg2yXlgzoPrz8qX/rDEIL8L600tVuHThB7gcOfDjsoUbRCZ8
         QsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901632; x=1797506432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=CJmiyWbFV367WtqoDhyzTZkcaK9afNKfWOoo7j93RL4weI36dZNjHvRxor5jYvZgOI
         rCzLae6wOMEfin7X+zj9JZie1a4pBt7aVOGsS//9H4yzM9clwC2m7BOS0rn3XESlUSLV
         Urydb3v3hxjRueyiNjEYEmrfXQm7aC+KkkGCcrXdJFsOMbiSEcE9On3zUTzfCEE86Xb3
         HpA37tc/GpnY64o4t2ihoSLoUJm7qODAQWGEAVjAhvgfW+Y+lOTzSDcy90Zb7arKNFsh
         oPf+q5crH2a7xhg3OWhPvgkxrxJYWBw1dXPaAwimkSZCbv3sQRLgYPEk+xaBpEA6YN2x
         O07g==
X-Forwarded-Encrypted: i=1; AL+hErEWeBgf2oe81bhQAtyKzOPWImrsS1f2zvfOvnZp6htBL5bObcr5Al6lsJnzEO7VkFogTKkEVDhEn2Ha2PPn@vger.kernel.org
X-Gm-Message-State: APuU4Z8fK8KRnMn2Jtph+hJMg8PeVQRJ9N22tDxeaEZDqaYM0aDISjoM
	nUK8MQSQw/UzqhUzpaRB5gPdCoF7g14HJXK21+8zbsOEKEJu7L3/W36yfz5VyMinGUWw+zF/SZV
	/KYf7tGTg5zvrUu+a5AchhBR8grPzFTJ41UVcAF8Cpl/LBsEehvdGY+Ts4S+87h438NUg
X-Gm-Gg: AZFdTZforfi+0EPborsAeuvzcYCgyLxLUPeJ9MXHvs95ZFa6OVkuLlYeboc2xCJgWEm
	pSOCF3Ihsa2erzn2/n1hkDBpaVdSu10CspdtSHAN3tL3Ypdr6A+FxmON6ESgLbmEWFdByB86FLr
	WDUXBS0t/K+iMIT112Hbspmyn7AdgLWZ9dpFvoZwbqP1dH5bkPcC8JIh7VOl6j1zIb2jXGTqJV8
	29jQc7dBzCd80Ta16YnSm0yCEZsPqrk8u00dMHE/6ydIZmgaj1XCJD/d1Us2OYGNpl5+bItFKx3
	3TUPX8flLaooOCSUVFi+aQ0Isy9vIwNmFmjsBnhiwVg6m1mSd5npnhIMz0k/d02kOruiwGH1qom
	7hIr09xA9ODbt1ZXsPRGefYQPN49WGLBb/Vw7kRx427KXTxNdnEZFovALisTQxZWokACg1Vg=
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59818901cf.4.1796901631768;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59818671cf.4.1796901631356;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm182391366b.4.2026.12.10.03.20.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:20:30 -0800 (PST)
Message-ID: <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:20:27 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
 <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXwQiFHrxvAsL7
 5N4PDQVAHenkEl6okygGibKobtEJPo/kEqQ3/OB3g8E4Z75bN4fc5B1/QN3KJe0G2ul25B6LLgO
 e83uCgHt+mkrlRkskUCarCtgjTrDqTShXT2iAsXGXH7cq5bFoIxMopuqWgVrQwYP67ug/6e1Rdy
 yYqtjIY4VlRHFOjjSH39qzR/AfcvuhTd2Vn8auXVmeR20L+mJCJpD8CJtT8ekfg4lNvayKZjtAA
 g/q1rVNGy1KgI0ZVmUal9eCcuLGY/0dJjZM0JMRXXI57qDn3BwChvS7ue1UcgQYI0DQHVRwWyb2
 agvcqICC9iiu4fPKhdLsOI9d+OA5kOPnpthGEKUpVVoIClpd24gn36f6ongepZ/2amSmnNoIYmR
 HDK5iTUh8U+DaaSPVUN9PKdIg4t+ZZV4ahP1vDvNdBKmVbiwJcBAzyCmf1uvLerVnTUdrOdL/s2
 c4eJSn2hzdZSFkoZXrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX0xspThWVubI/
 o3oQtMUktKQXv/pyUUBkw7/uxK+z9orOUg6UZJccIb5Sxc4+CfB3Xe7y74yEx2MQH3brMDxfJRD
 1OY0tGJ97t22SbkNNZwvMfF578z/sao=
X-Proofpoint-ORIG-GUID: TgN489J6WoJ7Mf9YIxQ3VIRJ1WsPKlhZ
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8b00 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=dbF9DJgcRSu8YSJjJAsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: TgN489J6WoJ7Mf9YIxQ3VIRJ1WsPKlhZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 12/10/26 11:32 AM, Fenglin Wu wrote:
> 
> 
> On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>>> +					u8 peripheral_id, u8 alert_id,
>>> +					const void *payload)
>>> +{
>>> +	dev_dbg(gio->dev,
>>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>>> +
>>> +	return false;
>>> +}
>> If this isn't going to be more useful, we can just move this print to
>> the caller of >handle_alert()
> 
> At this point, it has only added a debug print. The IRQ handlers in each
> consumer driver are expected to handle the alerts respectively. I wasn’t
> sure whether any alert messages would need preprocessing before dispatch
> them in future, so I added this default handler, which returns false by
> default, to add the debug prints and allow to dispatch the alerts
> through the IRQ system.

Right, what I'm saying is that this seems to be transport-layer-generic
(and while at it - are we going to support transports other than glink
in the near future?), so we should be able to move it to
pmic_gio_handle_alert() and remove this currently-dummy function that's
specific to the pmic_glink flavor of GIO

Konrad
