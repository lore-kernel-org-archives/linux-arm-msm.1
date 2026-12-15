Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350136;
	b=Vf/eDPeM517C9j7JGBYg/6bj8Dk8/QMt+/ixbjF/cQqiHiEhOAEu0smaKHSSKizH+LkJ
	 2Cdxi4R/3OBE7Fz8xl0vWPKFGeuptQIDuk+cB+LyZGCKCVTF0kVD7W0EMs7l61IT9iLzf
	 ZyCXJ4GrGDSWdyiRPRxCzaU3fePTT12n/4bLyK2b9XqcTBGPfQX3Zd8KSNzPmirAvqKK7
	 ydZ+S0Bjv5vuk+Xuh953SCVCzD59X3ZCmBpG57HcAkyrE4Vfrw7hBEy34seVAfBbo2rgg
	 qBjeJOnqymFPfsbIXSF11I/pqfLC3bDVkIXF4E3zbvGLPLqmPSqhB7ZwG9CORxaZOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
	b=Eqx+leLIq/ju6E0iWv7kXB5N2VZSb1T+7M72BDvN7bg3YctVP0tFaoOdTaxHO9o4tEGE
	 GJq5cjdALHtkvOA0lfwjJKFqv8zGcIF8dhvl5gMpAouy8E5UmjIxl+hoYU/FkZpgzvaNi
	 nrMCFikh+/uvBLqpk61oLqOe+KlzZXg7hzbSPm1Tskhpi97Tu8OcRAQlpBRBW8Eg+G8/e
	 x1aV6EUKfdWB92y2KvEla03jivl0xvwjbWal3CGeTTYbshBl+zGw84Du5SmHDYoUOU1qw
	 8ABgBudjJiTAaf4DesHulujCs5DU50XLVXxIkW+vc62HbT9nDW2kFBurNkLDxxWbOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA1B606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFt1jD742848
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=; b=lZLVKOMIkhhXx+6Q
	oBiaprA1TjqK2TJR/3lXofFVYMiea+Gx3+sw9YqNt5rc2rzh5NPLxe1I+YYhDITz
	wDnmpNBXCwlD1uflJaC+7jDPu00W5i6CQfDrRcjv1N8vMvHlu8TtYFJqdNZCh2T1
	vieytRv5dPYEllALu/0DjnpPO6syzl4FWdg/+Z2W+WoAuqIJeaGE1KlKDoX7nx4f
	qUg7ZSqguk82i06g1LLwBF5sbeOfNNWrgolmYGTYPpAQPk2hluZ2DGRESXQTUizB
	aFB8pk2hwo09tgZPnJqz9KzFUMSKe8lkFvOm9FM/b9izeohEwG7k5Noe0AmM99kE
	etn3RQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4804y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e8d663d7aso17401861cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350135; x=1797954935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=eWfMQA+WdLIIMPEq5MgzyhYZ1Dh2lQLSzG9sZSoPudlGUlNIMuZ4faPmlB+ppq8j2T
         HXIVi9hZEhEsQbfaJJqG4SXGtlKQQovMNq60f+C0TgNinhjpUqD1tcT2CeHLClW1b4OX
         SLwDFlA4GU/a/QF07rNdA8wH64JWpjm5Pur9iF2PSkZiDwBarmuIcyfDcIyBM/rxDgja
         QmCZPbqXL8AWNSKGG3A2xAJgGWrHMqobLQ7OohWcJ8jdWrXQY0rxw3WB6u9neOR9S0dR
         xlXD8b1mmoBzZ73yyzLiWLZUGK+bKbpB6hfiVWH9ZQPznZIueOUOPmnbu4a6xMXRFJ0y
         22pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350135; x=1797954935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=tbHUwOE7TLb/Ed7kvtXTvkvwjzjwKdgYQAuQNfThVPikRWr2Yxapg0manumm/fdmSB
         2LoGhn/1ZGvMpWqcKPhk/d5BzIF4bSMwwCc6zbpIRLIyrfkp1RLT0jjkUynMOQUwed05
         FmPA1y9gXecCcu6o2XZqwqnob9e0E7pBU4OoBU8vlTCN1G9pZVpOn9RQuboXAz7zhZJZ
         KN3+l8R6aPjuFlNZs1sT48S5oG7XTZt90tznWhNlFSK/PW6a9cZXCvBhA37FjaFuszOe
         TzjdrfOs1OhcWb1+JddP1O1YzIZz8Uwm7zsvc4l4Qk/xWFoW6ZziulMEcFjMYMjoPzaQ
         panA==
X-Forwarded-Encrypted: i=1; AL+hErE20Rjaz8+rIc6/aolr3MZOKbTPx2/N/CeSxb+209VHP7yMpttYj2gjzsJOOn03Sf0eKsQD4dO0R+ZD6pHP@vger.kernel.org
X-Gm-Message-State: AB4q+uHaeJEzNE0Uu9bofcWJveje3TIviwc9CDFzhzz1BTjIinNcbyFD
	NRZzQPDikO13mRnZ8tdQl4XZ/nxpSJcgDtAwWfpHJhT+yd+lQ1gKvmipAiJT3i1aPJa05/zjYUT
	vWWiHiILv6g8Z4MjVTJHybXlwvd+Bg17496JMIiEWv1ct6T78M5RSkzVU7Whvll3KWQjI
X-Gm-Gg: AZFdTZeVwWv/uW917KcyGdHofn+qKNwokYZSEdYq1Mwc4y3QgfPktjtvENR67NX30Jd
	GVdlexjsSkv1oYDb/rlx9rWAb0iYXrGWxk2UD83gUbwejk9NX2u53R/wsOhhD0Ve79x5BkqpNYk
	VZawKZaLYTarLoQsSqXBnbrgzUjTHcWtceLz1g+2qIcnmSXJTohuEoFt/A/WGVCR6dMnGzRk63C
	Jyw4j+2IjUJYuPfCArb5JOIZnAEE7ICRAF2CLriWqYhndeOWW7vFy+T6F73T/mWPWhj1hkC/tft
	MELghMpFV7+aoMp8WGwhbdcLQBT/yyYxwZkm7UmNSuke74W5iGlHb20yCaNhpRrvM8yBK1hsCdP
	yNaFbUZtFRo+v2QvdR1khrsXyt3FS2S154NgpNLfb2E9SwgYyE/rnGBF3eu1dXoD9hNfxu9KrRU
	yhEcpdRcx4y2kHqSDWuLWxglH1H00IYjQ6aEw=
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97931371cf.16.1797350134419;
        Tue, 15 Dec 2026 07:55:34 -0800 (PST)
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97930871cf.16.1797350133842;
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm89129625e9.12.2026.12.15.07.55.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Message-ID: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:55:31 +0100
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
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX2wsXssNUdWiH
 /rEzvfh7k3ASQL+uevoy+wsK9moAAsn+6YE4HCwImb9ECGJJ1q0hctT5melNJMPZtPfnbYnSaMf
 d+BRbHNQNbmL1igWA6oIeDnaAW//4ic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX5yzv+UnFkOjj
 hqd+odnc7yMGvm7SfqQI5Y/6TbBDp/Pyw/Ze1dEtViCCXL8nnlLoUDCV6CKJPVfdjUvJgevduUw
 zM7iH5xRxRMBPgFiaMjOCYakh1N/2rLsbRvevrB1HzXeQcUTJqODJERNhZ460bVq2abCWPKYypz
 eYIzy04Z49lf6tBri7/8OwWByku3CZCKuZWZLTyfxi1H2YYcPo3UVpfxxo5ud4gcN+Ptsu8UWlf
 RCcVXuilLQK915c/m6G0QJZKlsISu9vbJLF8rRgoizRoOJ/vZoaGPdAM3Hi0abfS8Vvm75oC4dV
 T9rJHbtd7N9hstn7UBk+OaQt/rS6WItkpZITc8O/VXRTgc0Hv6xP4a8+ajbv5p4o/9LvZAplfr+
 v+C9F1cQnYWfeSdQwCvJ4VMdFjMkfPZn37vnOWBFMwK3OruY2ki/wahkMQV5XSpd30i4H5yUTz4
 CJ2+s/DvvrqzghzAfWg==
X-Proofpoint-ORIG-GUID: _8C91DWad_vmZo_AK1BKy7qWC7gN5HFj
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2162f7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=i0arM5Q4bOdGGHDWnUIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: _8C91DWad_vmZo_AK1BKy7qWC7gN5HFj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063



Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel <o.rempel@pengutronix.de> wrote:
>>
>> Hi Greg, Andrew,
>>
>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>> Hi everyone,
>>>>
>>>> I believe I took into account all the comments and got the different
>>>> reviewed-by tags from the different maintainers for the changes touching
>>>> the files out of the scope of the 'reset' area. Is it possible to consider
>>>> this series for merging ?
>>>
>>> This series looks sane enough to me. I recommend this for merging too.
>>>
>>> Let's give akpm a try because he does loads of merging.
>>
>> could you please merge the PSCRR series through your tree? I wrote it
>> originally and asked Faruque to take it over, so neither of us has a
>> tree for it.
>>
>> The series spans several trees, which is why it has not landed in one.
> 
> I was expecting this to be routed via Sebastian's tree, any reasons
> for not doing that?

The series is posted since Oct 19th, Sebastian is unresponsive to the 
different pings from Nov 2nd and Nov 5th. He must be very busy.

Bradley suggested to ask Andrew to pick the series as the changes touch 
different subsystems.

