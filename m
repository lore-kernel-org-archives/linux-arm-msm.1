Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036463;
	b=eCJqyVXoLJ8yQBO2ApGNfuwt4MLHbM5TJIwBGjYOv9c+GcazVnvgz5WQbwxKBr+77FGh
	 AAlb4iCUfFVNSYBz+SOw48DNCG+cl2O8VUrTBDiVq3Reh5dvNvzt5sdR5qV/CjJY4kED9
	 XBBEymNi2BtRjag+VMiPQiJucgoNHh8NwmOl+MS17PjpKras+d1F1EmsJqCDKX/XrwHPo
	 HY7ZEwpaukEj7VfRSemqWFuuQsxiDzj9jYIAQm3BqLYJkLGO2cLn0C8+94mII5qlfhe66
	 or1Sev9lzEnta+tmhH2+zIyK9VQAh1ZVj5vgPqUseU9qieWIRUNulU+XdQ7yD/17Ikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=;
	b=YxUhKAebhwNirSx4fJ3hu6It4V3rd4T9a9CaiHkn0rwByvXp2irTkJd9fS6cP4px3m3d
	 wReqRXzKf0uW9Du1k6R0x3PzArK1G6TXDSVoUs/exDU3J36FxeYYwedOOkH474/0PfamU
	 HRPoWapUzqAUyPYtJza7/Znc1/UOOjltrcKHF/FLBqwpe6zgKhiasAZkTHdx9JbcUAMrf
	 1e6AJV6UGVeWmR7tnns/Hjau/aypzxcJUPa/kuWA5Zp5T1ga7lqk9K3MqAFLgmV/bE1yD
	 methXlSHC829nyDJjTT6nKjMCfBhFbzieXOGDD/4iwXAqHOLQmXl2Ov07aJwqOSZ5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k2MKXolz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvIw3izY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11078606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11078606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k2MKXolz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvIw3izY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2bS3018028
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:01:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=; b=k2MKXolzck+hAVfw
	k3f88XXYSyPSmNK84P1Bom74vPEzWo1T0Y3w8PH+z2AQH4mUJNs8+BUXj+DMnzEm
	1QL8PDN51JlI7i4wfML5mZZBykTebJZSxWIgvNzf+rhE32gnvNOIxQxSDGkH1fY/
	reqNu06cjjFepQ+RwtvBaBwLfpepmc/6tJDuqHn00Om0crpmUzfoeHcjCNC1WNzX
	LLl0FXbnR1e6BolhldpIxuWs0N2qsKgbLKD3XllwkmCVamM2eMKnq4UC2M+x6fLo
	MhDOaiRtxmhFdc4KOVMMPX78lKFmXaIiFc2RSwb+uqAYeGOszJg7YcSpVkwmkRZ6
	hl8GUw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphatd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:01:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd66551e02cso9566340a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036460; x=1796641260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=;
        b=GvIw3izYebOnY3RRnYmyibJrn3NfLWT3imh+4zwVGv8Te3DbfvYyGOtz1YmdeSmO5u
         VYEBI+cq+yy0Y16uuQCtz5NXR/PQKYcnS6FP8A2Eaf/pDZTXhqoXHpOVmTT0NLH0XwVt
         wfBW3+YgevWWSKA9ZitYrhRYCwNB6XDAdJKiY6Khw3YiFCJKy3cDLCeMOsXSh1uGyKib
         HiHYB1hwkuKGo12srEK7s3i1IsBL0XjoYN4gvK4wBQya1qXqH0MmxAguJH7P63tm1X7Y
         eFic31/opPDO1RgELtv9azCFt9Dj96WhVJdKS3lI4epThSn+sofVWXLsRRzMbuiZt+Sr
         59oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036460; x=1796641260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=;
        b=AgktRrJT6H19OPf41/JEvDfARf6rOxRPHkBysso5u5ADZQvXDYrWPp7+NiCvU15J9d
         vaCDSwxODnn/tMgk2lmPLwaZdw2rUr/7nDWJDxIplkrVcBZI6TvtIADj1mhXXl+G7+8T
         wEjpYXK2KApjU/I5zQ+K9uGCiGc2mgjWrhMLEES7+IJWvksgNdFJsZwrYIA2O5NqFxwv
         r20gTLxWkaVkKoEZY0iXWlmpZQenzqIkZ+IT+krGsIWSKZLoWaUAZsy0dtC6StXiQGg+
         hgFVr0r9EgNOoAYl1bouV6Jj3cil+kP4R6nvwF3OykqCOOjRCP23fKRO4Qg3RlpVteRc
         mBvA==
X-Forwarded-Encrypted: i=1; AL+hErHgkB59NZtJc44S3cw3f8Us0+wkxGXU3TRJnJPQrHY5vV2+jRTx8glFXQwsOeJ88ZzfL56+JpkbEzjgFW5p@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sk/PGZJkAgVOimq3mtbBZabsPCrCCY+p3vLmnMhMNc2q0lIxT
	IpogTce8NOFDVioRpEavbhnZMyJdDyTWJ2da4CDFQbsQIcn6WHefb1BppkdO4UXwOR3cUYk9Zup
	RyhXE+p7oTyJ6jcssparNSkzcv1HLOD5gpx9mCqMTcM2AVJVZ45CTPfOe9yrNXTkHMFhO
X-Gm-Gg: AZFdTZdiydIc7tmebapatBOlyAGQah+0T/XYx8t9sIhEXIBrM6BUkpkxiFWYC856M7g
	5YR6LMLaAmRALPmLmlE2fU9W7LI1ExZg1xmfUXnWvpw2amJ3s8VCtI8SMxEfoVrTvTtr8RETvrU
	sSMswwFr4g0mgjla+CDVyOjdJt+PTKOxiZbeRl+DGexWxQ5CmyKKVj1zpQ+h3Z5J+LQ7+sxL1jC
	atYIRKCFkzllO2tMiU7gAfQ9nEeh6CZbA1o7+gZVilfrXFW0EzjCYV2TNqsRsWZIgNCDQ8tfxWV
	x/qSKfJThPLUUkBtCeEz9Zl0YBvmQhqUzvskgoLfIZKJ5YAmUQQNKN7DY3Fq0c9wQsm+zXzZDZA
	hpGtYpbiqW9OhPDnDRCc8DCCrBC7OgvIKPXvXDNFQ0htkdD05HCG6UaLMFbIUXHMIQ0/atzUCwC
	EKMg==
X-Received: by 2002:a17:90b:4fcf:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b5728d2e6amr4725264a91.2.1796036460344;
        Mon, 30 Nov 2026 03:01:00 -0800 (PST)
X-Received: by 2002:a17:90b:4fcf:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b5728d2e6amr4725132a91.2.1796036459197;
        Mon, 30 Nov 2026 03:00:59 -0800 (PST)
Received: from [10.218.10.142] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51923149a91.4.2026.11.30.03.00.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:00:58 -0800 (PST)
Message-ID: <1cfd168f-325a-4d2d-b79f-3f79d14a03de@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:30:54 +0530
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
Subject: Re: [PATCH v2 2/2] phy: qcom: qmp-combo: Add PM suspend/resume
 callbacks
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I
 <kishon@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261113103111.156476-1-prashanth.k@oss.qualcomm.com>
 <20261113103111.156476-3-prashanth.k@oss.qualcomm.com>
 <179578690105.13164.10122053052435645688.b4-reply@b4>
Content-Language: en-US
From: Prashanth K <prashanth.k@oss.qualcomm.com>
In-Reply-To: <179578690105.13164.10122053052435645688.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mYWXhW34q7cWNHL8g3TWDWFFyDmfeMBR
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d576d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aUfI303XAKCfRJQOB4MA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXyYey4cgLvww3
 GUziTdBhDcy1PLcLmNr369ZuijHZVNspDOXEHL1kH//RbMaEsDRQwuWFlYGfkg/1jM+m+BonY2H
 d1WhAUZB4xl9GjpAV/bP2kyVCKb57aE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX4FcsZ+ZQYgBc
 o670GOWzkWDqHLNY2WexCWBofhJVIFYjvn1/Ozv5LYQSyGnZFrZP2rOqQxz4D6LJUuBMbxWEave
 iLxW16mowrt9zNL+kuhwHbzUBY2vtN+GOq/XzVSvleYyauyz8Y79qKUOuucAXW901L9zqXPKNNx
 xlrPc9+bDZUilzMhPRBxgAMI4jQ1+7JWHX74wmE+ISz1idk8CvmxFw0loP9ZJ4o58rAN1Zm27WA
 JAnM3IZyOo2Y3iB0Da3wseANmR6oH1pCFlabeQlPpnRtV/V7khuEa5zbW14Qhw8EbfveawCIUz4
 jT+aYOo392Hvv4crRqXIDhEmLmCUxD3Od/PBYjIgC9Znm6gXlIX/bR/b0uxNcWm64x8BBCsUieC
 2IlVNs8o6LL/x5D+bJRi0Zy3+P6inGnv74Lsvikin8AKMUJHaQOzOZ2KXDP7rRuzRgKleBx/pfo
 uxqa3wZxEZJohBtb+zQ==
X-Proofpoint-GUID: mYWXhW34q7cWNHL8g3TWDWFFyDmfeMBR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043



On 11/27/2026 7:11 PM, Manivannan Sadhasivam wrote:
> On 2026-11-13 16:01 +0530, Prashanth K wrote:
>> Currently when we perform system suspend, the phy clocks aren't
>> turned off leading to power leakage. Prevent this by adding PM
>> suspend/resume callbacks for the qmp-combo-phy which toggles
>> clocks on/off correspondingly.
>>
>> While at it, add mutex guard in runtime_suspend/resume in order
>> to prevent any race between RT operations and phy_init/exit(),
>> as it can lead to unclocked register access crash, underflowing
>> the clock enable counts.
>>
> 
> I don't see how this race can happen.

https://sashiko.dev/#/patchset/20261022104321.306679-1-prashanth.k@oss.qualcomm.com?part=1

This was suggested by sashiko, and later Konrad also suggested to throw
a mutex guard for safety. Its true that we havent seen any issues for
now, but it would be safter to have a mutex to avoid concurrency.

> 
>> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
>> ---
>>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 ++++++-
>>  1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 187f0cd11f6c..65d280f45db1 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> @@ -4717,6 +4717,8 @@ static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
>>  
>>  	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
>>  
>> +	guard(mutex)(&qmp->phy_mutex);
>> +
>>  	if (!qmp->init_count) {
>>  		dev_vdbg(dev, "PHY not initialized, bailing out\n");
>>  		return 0;
>> @@ -4737,6 +4739,8 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
>>  
>>  	dev_vdbg(dev, "Resuming QMP phy, mode:%d\n", qmp->phy_mode);
>>  
>> +	guard(mutex)(&qmp->phy_mutex);
>> +
>>  	if (!qmp->init_count) {
>>  		dev_vdbg(dev, "PHY not initialized, bailing out\n");
>>  		return 0;
>> @@ -4761,6 +4765,7 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
>>  static const struct dev_pm_ops qmp_combo_pm_ops = {
>>  	SET_RUNTIME_PM_OPS(qmp_combo_runtime_suspend,
>>  			   qmp_combo_runtime_resume, NULL)
>> +	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
> 
> Same comment as patch 1.
> 
> - Mani

Yea, that sounds better, will do that.

- Prashanth K

