Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576779;
	b=bj+g5x+5Di3TaFg2OeFrfTwD1qOKcrAc3BrC7olRVuJ2hqTDWtHsJvE/aNQgcEWsw75m
	 tR1fsM4odAR4dvRqZUoNcji0JMK1Cdg4HmbiWI7QzCXDKALdWZOURv7iqb1B3q9B5RFiv
	 1SB4v2NdvZwgDdBiepz1rNwRSpXnttr1eWIzdKBkWORGNYPJ62Au5hJbi9eFu8YAhs1gF
	 OJhqaDnlX/jSdllv5aYY6Nwykr/cOZmqpI2vyRKx7su7rIwiuv8v9FUs5IehJWjig/qWo
	 639g1wTKbb0j4lmtWfsrjVnpZIsaobOnrvtr27wzkGghMc8Uq0YkKeVW4PMkc+1GQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
	b=UgShcGVaZgIcolm3GIfgo9cRK7aJFtQBs160wL7xpsnbLNK4i7o1EPLKoW6TSzoc8oCr
	 79mpBugCJoZc7jUP0TQS2/vCcFMfT0dvnsXIe6dPckwwmCd/7TC/giLt7X4MdyllX7KcM
	 X+sH9dXdpqPlNwImnbe1lFazb9z0swUrOQ4aEqRuP+EEtAlDpa0HNzyTxDRyMgq7J6WgR
	 YFtdoP5HcLyI/Ce85MT4atB2IUwQY+ff/IIVWemtXC0bOa4gQmtpP6unjBuwe5ki/yIyN
	 tIYJSlIWaU5yZoz3vxjcyx0EX/wXst5ItspoEh5hEdyOVBtNrxMp8MIL85LEYw2UL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A956606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A956606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b30R391883
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:52:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=; b=HvQdy0TQvoygW479
	d6KBKYqr5b7B156ZySFIsyoKgVTeMBK+29Fjgr1muqbriWgdqvSX1+QhDmjGsrIt
	H0zRUr48Y+O2YJu3Zh3wInXLbvJUGum25fgGW1ZNOrqYEwSIFIJYO8rSIp+K5psn
	i0l3UvAy/jOx+YXWZWDtEONJ4BLJj+ES98Kyc6uWbE59JLIopS4SnB6f+2zMBKkx
	odjyvFXCMc0MWiQ54tW9n078zooEKshA47Cee4LhDT2inpla2D7fIjBqlEIJRq39
	bHSJ47afhMv8Uy9vVZ4w4XI9ONLeqGe83d5kOoA9WEJknkK5zkYWdnGqca1JjjJq
	Q4OWFQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht9fw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:52:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so1842571a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576777; x=1798181577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=UVoarq6Hx6zzKL4nTJmWDrghCcXvn+wv6qLCzZYJhiXRF70Ij2qmYs+uFBH2f0KkNX
         w8QrGMLA67xgjDw+3glxooLcheUNHIV+npmSLzVLDcrCjsQQNyXcYd9mEp15VTJBcZXV
         kdR5pN9DjLB1p9BLHNNqhtGCccU0SsFWBx93UTDZt8RAgiQobj05PrzlZWrDzKwcznoU
         mM8YtrbDKMdu/37FEKpcXry4eOIsmyn6RHlMlkIgZNlV+0sZne23X6/TOQummlUyNw/g
         gBcCVOdoWVUukHVaqUh6YIor7mmOzR6HJRupHB1QO5p+w78t+DzWY2vVlh/IZHV8Zf8f
         XYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576777; x=1798181577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=ilMmoamMzcv5UTOVGuGnNtr10aPG8I291lHwPxcktjO0zY84zgwk+a8sXBbkPpBEcb
         Kz4lWLAwaCMlwn6W6PzyhGwp9y8qg7SUdnSZs0jmlUEvlYgFtZnVjftTWovwgULtb+44
         hfjwfPIpPtJoKZU5MqV40ap+QQo157KpqCghGbJBH2ZT2Klb0MXXBaY7giEny3FO47Bj
         r8YLKLouP+dwLKza6NrTSwaSHb951Hq8UJR57NFrQrZdYi9Y9UDofr0vf5ezqPgZQ23f
         BScMVEkuaqgBj4vdTs25uU9mBvKA46QekK2qeflzi1PbT+9AqHGVzv1hcY8EfsJQgM15
         0ImQ==
X-Forwarded-Encrypted: i=1; AL+hErEjvKo+xwz597kWGjiq3WPD1OaMzyddqGdIxJURRq6+TJ2Wj/Bog5jfuX7mxDF8w8DCjS4LxYiQ2cMPgeNv@vger.kernel.org
X-Gm-Message-State: AB4q+uHdDh1VpFEc5jEZZ1OIm9N1c0UO6fmEL4ZO3n6YKY2M9C29BqyO
	3NHn6MQ8SWehnPSWZYWBCZRxVymUUtz9SIcGQGRjSVC/2px8yZPdi12teb6zFLhPsEX9lLaXE0v
	rnETcDWxh+MKlXzJRpE5YG/fFBP8Dfs3FF5f3yNvGiyifIhipbOZxFwkd4BVqOFjSI9q8
X-Gm-Gg: AZFdTZdg/bWLDP0JFniu4zZm1o7mC60sIhkNzD0AqSrugI3Yh8vxHHI6y/oztBKpELe
	BsPPdDXQRC3R0x7Rex8l690vCEXY/zoneOR8QV0YDU5c81Gt6HejxmC8X5BIEpLUPsadpJ1IVoB
	7455SEAy1YRB+ElLLezQT+hMteFBFP+lyGET0+BwATGAc3QedGlETOEMQ0bhiUgNk7EuV3PPKmh
	caSxnSbECJ7aArTEibQePTxeFoE7mOopym4aArtkWylT9L8XlbthcfuUOt1VSuJ2TP4X0wWSCJP
	oqEzZUM27gO990lNgkqjGLhrr7cAvhio1V9bE7ubzuJ85RLTACiWHVijOprzQBikE2Lb3BbG8I/
	1yLutbA4g9VhEjM1ZTS076VwQeGeFws/rM2O2x415N6QtxGly/legBLsbhtNZg6ioc3ZarD0h4F
	Hf1y78olYbFeWT+Q==
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572910637.17.1797576777023;
        Thu, 17 Dec 2026 22:52:57 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572890637.17.1797576776524;
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Received: from [192.168.0.7] ([183.83.143.116])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm8146495a12.1.2026.12.17.22.52.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Message-ID: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:22:49 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
        krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, neeraj.soni@oss.qualcomm.com,
        robh@kernel.org, sophon@radxa.com
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
 <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24d849 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=XzOezUabs8c3tTZfMsHh1g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3PXqKgVaiWb1JZKr758A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: QVyZO49e6xHjf1qVrl0syUmFV5XpiWhl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXxhWgSZLbZies
 Hmz2oXhBTJ/1aUlbDc//pyIm0ZIKB0/nX/gJsc5raE5rXkntVIum1FH73wb9Ic0H71qg5WbEQ6y
 MZ4D9LtWS+5W+RD2AbVaFuvXO95z45p9uHqpVfYnvq8pTj9CNQ3KQnUjkBIgiAEIuqoR1hUCiMR
 evXhz8NbrdPyvR1RIkg+Y89bylDsoi2bZs1dc/LTP66TgnAKFDk5lRbeswkJHKthH1AywpQAMLk
 gkHZoiEeeKpGGykgZWnshBzYoOFKpzV3kVenr1uB97RuWT+PJ1+M2fLcevEg+p80GcdLtZCo6yG
 XS794tLj+JDtNyuZ7MebU3k1iHQ/LDpqMb6VIazrWZ+uEUbao8VbnYNVVzObof1Jpth3ArVCGfO
 BGpE8y1PT111sXhHz0meC8phx2cNrHSAJPoizFysz3Sieen65cUfKhs/fSe2KoOAIAznn5WjAZf
 VGqUVJMH9U9JyHVkyRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX4Oj/vGaclHYF
 AAM2xpyzs9m0EHt09k1FecqDdiIGGtndPIaj9g/S1QFfMiAIE4SLjvzq7g3IGBE/jU7xs+JWHn6
 /yYmbYTRr9df+R2zCGLf0b9bbYSfmFM=
X-Proofpoint-GUID: QVyZO49e6xHjf1qVrl0syUmFV5XpiWhl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

On 14-12-2026 17:43, Shigeaki Asai wrote:
> On 14-12-2026 15:36, Kuldeep Singh wrote:
>> Seems ice driver initially deferred due to qcom_scm isn't available and
>> later probed successfully and sdhci-msm try to get ice handle but seems
>> unable to get and device reset could be due to noc error in QTEE which
>> might be causing this issue. NOC error details are usually captured in
>> TZ logs.
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569
> 
> qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
> due to waiting for the GCC and power domains.
> GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
> ICE succeeded at 17.38 s.
> Also, sdhci_msm remained at -517 until the reset occurred.
> I don't know how to get the TZ logs, sorry.

+Wenjia too.

I went over serial logs and seems ice probed late but shouldn't be a
reason for the crash on emmc-ice.
We may need TZ logs to check QTEE behavior and infact debug tz build
might be needed too.
For fetching TZ logs on device, I recently posted RFC series[1] which is
not complete but I am going to post v2 very soon(by today or coming
monday) and that can be used to dump the logs.

I don't think I have a setup with spi-nor booting combination and having
sdhc_1 also enabled. Will it be possible to repro the issue so that we
can fix in firmware also if needed?

Also, can you please share TZ.XF version for your TZ bins?
strings tz.mbn | grep TZ.XF

If yours device is non-secure, then we can have engineering tz.mbn also
for more details.

[1]
https://lore.kernel.org/all/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com/

-- 
Regards
Kuldeep
