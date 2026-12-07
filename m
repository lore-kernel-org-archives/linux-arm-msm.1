Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656563;
	b=X1wJMU8d6LVVFV1XdgCovnnplcLlSV2hiO88phXAyeyBtLz5UenvpGp1wPIyY0mw5r12
	 uBLXV/26H7AfysunZBKdB8i68LJxWIQtLJGfuEAOdBBiNKorkXMnIQ15S454cJf6XktJT
	 o/WXUtkdoWrPNQFbbkkM3W2IA6gwCGjU8/4iBd1CEuW6G60MrPeXmNjaDNP8zhZQuE6nE
	 FP1Sil8v0EFRbwwvT8Ptdry+6yb+GkkVVZ8V82WZtIDUWEJaOUuW62C9K/Whl/dF+ibSY
	 0y0N2buvHBK0o62FAFPZECYd+vlTXzDtEPfEBPVrYLcPFum7ylUjsG9yBGMQWmMT27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
	b=aYCSJBPWaaKJXH78b44JCTgDSUV820P3sebbZ7tCrvLksGkB2bS+lMblm+vk8ZtJLLTK
	 1U9BFX4AS0BWPDVRsz+p7I+2Agnva+3vnuH10bxci+yDSzuZD8Z73fiXS0qa3hukqEAa6
	 PI/W15iksSeqP8RCPy0uOmlFtKlGU3mZhDfZdeTdACNAdqHjpm0A1bW8c4MT+r70ItZwE
	 A6mMTRKz53pDnqXb2M0Zqgz3Aec5JqdwU+ckaSm5V+vWAt19UJ0Udg1BK8k/vZlDWSUOK
	 0PlngHEo1HBymKCbJuMGeCv+yJ7s+7a1apSNqMCk4YRSTCVurwQ5zA+XOB9vGPc6nCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3o1ysxk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCj0Bvab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C27606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C27606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3o1ysxk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCj0Bvab
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqxN1527233
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=; b=H3o1ysxkZP9l0Hwu
	orVedTGByOREGQ3llUUJTPc8S7LyEAoubVRT0Z2Q1aoMJNzgAfGIOuh2IEbQv+7k
	K1b/4hiJrtir2YlmI5CS7IVzb0dtp6T5vD7gb3TF9OowiygWtCMccWE7p7vq3YV3
	nvysmunS+zrH1Hz1Jc6hXELC9buE6OAsDVPBEWnvk3Lu5oSUfvsxr4Q+tClVPGZ0
	/aGIUK6YW1iijfTS3Le3GcmqPsW0rny71QAfviLduCY6y19L9xv8E5Hwlx/MTQyf
	8qOLNOEayWbOsn8iiQTR5Io61E/59cGVbN6J6drXgvzvP11V7hRm5c4DDLz8Bxtl
	y2C+QQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsh5w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:15:59 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so6265411cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656559; x=1797261359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
        b=TCj0BvabN1H7JZkzkPMOfEDa1lQTJKIpyTzhjpx+utJ1+/6M/WZGJ3SwxeXwoPeNfA
         j/l0j0o2gShmmxc43OHNz7eCautfITWNHnD+755e009QyzpEGjsICY2mzdt6JlTpvJb9
         q1wGdgHyC7xVZRfV4miANT9J+Xh0xGK9xQSjb2g/6ik75NM4lNu3zOZTVWx5EQCnLKuj
         DQ5fprD0A01m8HFtsvpjaNhd2PAn2QXYM4rpIxy7RBdWQH32wTojXpq9+Y1K7sBtPmFX
         MZAVgeyYMmQHGykGaqGPJtdWbIBT1ouT69qKggDvQ9J5PKVBFlvwnSEuedDxa7gWbtzw
         tXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656559; x=1797261359;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AAvVB/SClfhn0zjtzsrfWi9RDBpBtto82tWiehtheo8=;
        b=x0MAFaF7PBO0uKRM8Cy58GYJaMaLNqUSrzMr3MWXtZkhIEBGBjlazdszrfMAnRhdld
         1oqejRWrN/H4/YM48TLAYjfY9NJ9rkpZbbSek9+l2M8j7z17D9SZnTdITV6BZbgDBykY
         IEw7e5r5kGWWcNb8tpj3LvLiYxY3/UFi4PpmyFzFLgozqPl/F8Kl1xQghmdY8p0pHbaS
         GUgyD1/MoZ3c2fffb5CtmcoUVUtEgSZy31PNt6y7sR71NKNycC5xwAhMkW2EQr+r/vxG
         cUZouE/ZHtYqSfVnNeF4LSxLw/xuWKaE5Q5Io4ElMBxSM3fPZj1fBLcG9Uo3MFw5qsAE
         2htw==
X-Gm-Message-State: APuU4Z/neqYGH8swEwSxwfLconr1OKGpmZbLe7h2C7wAdkGrghf/eOuE
	0eTzFlAQGCmtC3VoXKLtJEqklKDT1KyQ08KtJMs0bhyaigZIApPIoRRhZsgugNL+k/XoMHC3Vnk
	mJvQInxPpjtx7idzyhpbYe0CKuSbss+d+rQCyEEWRsON29kh4VNcvZFRtrw16EYk/bYO3
X-Gm-Gg: AZFdTZeVkHazIcW0OWU1ZwhxAKPnGWrFS1K4lNd6eM8M5hlQiD+EtaXqxc/cbB//mC/
	0WmE81rMe1+N8yKkW72s6DrMqC15xhhkVlrbBWsyL8Ym0plsuR/ePoQjEzyAQPnSUgBwCGfd87T
	HDyeO8wcUM1TBI6QOH04n5wV59xkotTR8CvEqUMaBxkh41C6jqiOh5L5gpaQ33hqevIDOshfDfm
	AAH648ol1bLQyrk8cbvZd/vjCw5SCK3W/8BmE/RDH/uWcjHPJC5lqMGOVQFXyubE9HIbsKFHMTb
	7wcvHttNumVaK0BnIX7VbP6WJWUoJLd88oeAmkvtZtONw9yS/XJkP/+V28pi86uXyLmvh4+wLnU
	PCIoQ/ZT8VLaU0GAAOnsPdR+0d26jEhp45ikignyyJPrxT4dnnXbQ/w0GXI3MpmbOZdJsow==
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr128898261cf.5.1796656558887;
        Mon, 07 Dec 2026 07:15:58 -0800 (PST)
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr128897631cf.5.1796656558255;
        Mon, 07 Dec 2026 07:15:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7eb6sm436336766b.44.2026.12.07.07.15.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:15:57 -0800 (PST)
Message-ID: <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:15:55 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
 <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX0CGnNzWwCNIK
 Yll1jrDqtTQhqn2bHfRMChn21eWBcFMPIifZ7y2vpuH5VsVgAuA+VUtqGKSXG7xh+S6QKgRMcn0
 iI3USBSN+bR2Ntavo9zwSDst8Y/gdVI=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16cdb0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QnbjF4nusxT457mITY8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 5IU-ErWCdvDiEJruZmTzwpaEXrjU1ETa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX/4inCtBElfM3
 dStGz4WmE96tvDm4f05t3ocQvUKrTdChWtA+N955wD5yIxqNhJGxRe+RgdoUlskGKDtmwi6m/M0
 VcbHiwwpiVluNbzG8zbuA7Seqx6rwXzlSRIJ3scSEGO48vOechJoQB0b7TnyaAsQJ2merSk5yhO
 hpoRgaJhy1lu8nziLzwagpFAv0EwdHIQ7DKwOqbYreBney7McgZHTiQEh9V1gV41XA4ckNLxw9i
 H0vzIiiAP/OsVv/DJYl6AOyH5FyFxrdhiVYEJlB0Q8VGilHxvSwHs2yFLkmCMierjriFl3qRKZq
 +J71AQJJbrXmXf0WhzXNiCCGOXIKIehjNcyC81VAMjCeJ5hsS4BadCMu0+utll/9mXWX/SFBXjr
 am+OIAT4ds4V6uzqZQ4vED6dVyPlRp0wv7gvHr6PBzdrM3zF3JhiEl1AzY6YNcZlonMQClKuei/
 zFGSVPdlCfu830SfDpA==
X-Proofpoint-GUID: 5IU-ErWCdvDiEJruZmTzwpaEXrjU1ETa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

On 12/7/26 4:15 PM, Hans de Goede wrote:
> Hi,
> 
> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>
>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>> it with the PCIe 6 Root Port node.
>>>
>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>>  &pcie6a_port0 {
>>> +	compatible = "pciclass,0604";
>>
>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>> unknown reason, 5 and 6A don't
> 
> IIRC doing this in the dtsi causes a wifi regression on Abel's
> Dell XPS13  ?

Huh????

Konrad
