Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512539;
	b=wWAm6sHjsB9pU56AlBKLVxTgrYFPG7+wWHg1tXHCTuh1tMQeakhouF9Q1YpsK00g2zVI
	 LONWrtXD+/mxuHGOj6OfJP6ghI+NhPj71lQlJo76QqVTCZ5eFu72bTO4pOl2KQTeiDsFc
	 ZdBx13KrY+lt/zbadln7iPPtQkhZ3nXyl5/RHbcRDXpjsJl3cUgSrPsXLjNN6aHQAKIKB
	 EcsO2yAvKKV8Tyga39fGqw6+70vGhudgRqZYoIghUV3msccEBLFAjrBsYaaNIaCZOs6vn
	 jy2gZGkMXYvkePZuVJg3ODO/5ejzaAL8x8aBaMx7srOuz2g7wxJAwGpKbIpJY/JuJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
	b=nEvYwCHRwht3Wx0GcJw30Dnbub7ydBzSkEUTXM1r8GOWyLFwHQJo5nfN4mzScdQsHSOd
	 QC5O/aMHJGSEFRja9uCtWye28vW1E1ojqjXta3jsrRQwYXTSD8npPMbMWOBjnp1YQhR90
	 0NzAqqOgUF7tObwvA3flwHnVA9PKUNXT5Se9UBEjW3eij9DG3zO1RRb+eGR3jU74QAMmh
	 MhOn+rDhEwpzMCt0147PFzDkxmzrUubZk9GxwUSyNnFsnn1TL/DepWJGRo10vO2WlL1+E
	 7gKamuyEJ/407PRfYB3YJ24J5Wfq1Y6Fr+D6zxN7h5O38UNzv9ip7DsYx2OTQcl4gKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iKJQ+Kn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1He8L3q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C197606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C197606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iKJQ+Kn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A1He8L3q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQcvQ2376197
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=; b=iKJQ+Kn81smQToF1
	JA9PDfimO+NiwQJFeoVjKYV43BfyoYjPLY5chkkLOKE6K8/YWEdYyrEEYPdgogJ3
	wnk5bK/uKQIt7hbXye5bgnMdWdReLZWUXN2E7ZTEzSJlQ7am9Uk/2b3dWQL7tytk
	Wvjj7Qi1Xap1uVAEgqrhMbc4qOBkH3BCfAn2NbYYbssAkhuOT2ODGFaM6syFyV5M
	QaSIJpdBHsIVtMqHq7FO1h91D1B8YyCm6b170yOl7/ww+4lwrP64E1rAfSjcpX8D
	B5POnhefr0o35X0/GXw+Pe5fv0xbehLhnhHTFOjNutZLZxMK0nQJfMP5XoeA5duk
	iNs5IQ==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjq1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:02:18 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-58047f752eeso180556b6e.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512538; x=1798117338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
        b=A1He8L3qihxmk7cokrMdcS+C3GtjkrPCwvX1lnV3UuOJTH/frDpSx6fxeUylGPGlnY
         T3YK0itZ6wo/xxeTOCZC4+HJ+YYtCWS63/Yfl/NokBKVuZ4EQmseAxcZFEKWZZ56FRUU
         lV9zKF/uqXE6u2y+/wAoIJt0RgORfEvtwOyAwmePN1YIpFz7ABH06JpJBmpNsTjm5dcD
         G0zUKAr5us9Ok34EJoCESikhW82cn3Wj9RYjjETH6OQUaZZPnCuzSv3uwd1+BQ9i6RPI
         ftReAdVb1CtBgxsx9L0q7XgcnnGGRy9nx5snThktLpLvKoLO87QwsdZd8aH9GBn5DHTH
         aytg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512538; x=1798117338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bM6jHCLsnyXso5xQxcqmx+9C6KkvETZt7LTWtntzsU=;
        b=J9vJTiij5Ks28/V3zkqQbkhs7ohdMwCF1bSe3iVf4lT1J+f3R4Nj7WBXylQcGf5fjc
         /0hYx6Rkq5CWNvgmS6q9jWVWyh90e3BTMQsYpEaEVjFSLINazxG0DU3P7+uyGZm+3jRZ
         wEc1vb/h8c+lTp8I1s5zb7enQOqTXQdv1vuQUB1vU2f03hAmtFzAB/RYIo8eMfeYzkDa
         bCsT05qTOq39TIbuEevpcUkzpOoTV1foEFbrNTtLJ5TZHmrJZ4bTneKxHOZo7tNIBNv0
         KnUhhTtufxkNvsC3CkrkznnMenTzvtAtMi+PhAcHKBH2VpO8WtHq1EgrQGPhL3KPnFno
         yd7A==
X-Forwarded-Encrypted: i=1; AL+hErGG2kC82x2GKSFhktD9JDb/TD802GkUjCSXPFLtvONsjsJNfTqIhR6wz1eXLydL+L48M4kBO93zu/pZxfzM@vger.kernel.org
X-Gm-Message-State: AB4q+uH3XQb0wqZfNhIPe+uLj/dvLBMRjXs8F7OAXINWDhU5gHIkX9c6
	2+bSBd4uVbRre6EcG4t5V0NTyIV6AUW46jQzOhKEBIHNp3YwAvpAs7uqGI0WMtLG03iI+Zpn4FF
	RiIEQ/HBlOYiMzTEOyFaiAjy3s8c+3sfT7al46nETqOuU8kUw6WKo7kxVqu7bGDbS4dwS
X-Gm-Gg: AZFdTZem2q48rYkWF6wHS6BNW2gZHwnpb+g1t7sCyIsyILTWou3phK1JpWri5yYmnwF
	KTiP4HBvrtXj8/jLYwKPuPT/J1B3QznGq+Ux0ARzo048t9mU8Ct+80m9Gz+eCWgG3+t2H08jIWD
	NtYMS88Xu0nhPWQ7eys5nIX5qZC04n9LFiOwwmAeilO6PYu9qCsHzeN9yOl9p8wH5bgTV+lDuTg
	u7PdilpoTEqsbpBKe5Cf+/l63jD9H4l1EkstZ4C8CVOgPx+vUECtxZYNa9R4Oj8hZoskkUc+CeU
	LzFHYhLn+uIPMaYAUaACjvPhWoqs9tVclGm47EDd+LXtjkXFD7uM7VdFx6F8Hv+7nNieiw6gl6r
	9GroTDR62tQClReLXlMw7wKwtW5w6NFpLJpNhJmCGj84pN3KRYNSxnBFgndq9A9jrk4BX2upug6
	t9S+WUXg==
X-Received: by 2002:a05:6808:150b:b0:57f:6b3:652f with SMTP id 5614622812f47-5826c45b8b8mr1865294b6e.0.1797512537783;
        Thu, 17 Dec 2026 05:02:17 -0800 (PST)
X-Received: by 2002:a05:6808:150b:b0:57f:6b3:652f with SMTP id 5614622812f47-5826c45b8b8mr1865212b6e.0.1797512537242;
        Thu, 17 Dec 2026 05:02:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm171688966b.63.2026.12.17.05.02.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:02:16 -0800 (PST)
Message-ID: <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:02:14 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX9FUIbzc11f6k
 qdJHal9ejWXAfsrNP+juBY4K09VOEhBO9E34zOoBHpUa1wfNK0va2rLKcH9tkAyjSaSIZ9DjyCR
 lyp+UpOhnXhLjVQ4mSHr3eh3KNeBF6o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX0JyMg0SbiTVi
 fCP5dG9utuI2G4H9BaBfQCT4vwP3HplpNiVeP+eSsSWI8kyRl5YRdKkCCkK4H3/3eE06ybUNF37
 imgfEs00N9uN+s3m/CVhvsoy+LsDlWjXmUvYPY9NfyhZPGwHYr1cFAjDCgCaY2nMqwFlHilHPoa
 FZ2hawX8CY4NPJmzIQAOj7jtfehT3AK9uZOe6RotDnboplKPCBHZOBpj8wYg58jj+Y26nv9v8C9
 OldUQjajw+7pa6JVuwWhIjepx3Irtv3hCzfDid500//h+IbjMjd/XptKzH0E3OSnncIo061oG5V
 hxkyTag8miEGUeQW7YkABTE4uUc6WPwilo/UpY+rx88WnYRY2bstIOdRqfizfdLxdCYA4VYxyc0
 /eK9RiHnZJDYN1j0mTkVJe/UH7oRNsl0FYRLIWi0dBggTIFLMFxrHlV9P32CYslxo9+ah9yTupE
 5nzpaQ+x7jJK5q0DKIw==
X-Proofpoint-ORIG-GUID: Ex5EYSq7daCM-zEUb09jrQ-CebRh7Ytd
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23dd5a cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=kI5eiBeCJV7B4U3Z8hoA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: Ex5EYSq7daCM-zEUb09jrQ-CebRh7Ytd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

On 12/17/26 1:45 PM, Troels Vognbjerg wrote:
> On Tue, Dec 15, 2026 at 23:07:47 -0800, Gopikrishna Garmidi wrote:
>> Glymur has an Embedded USB Debugger connected to the primary high-speed
>> UTMI path, allowing the SoC to be debugged over USB.
>>
>> Add the EUD node with its register regions and PDC interrupt, and
>> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
>> role switch. Keep the node disabled by default, because the driver fails
>> to probe when the usb_0 controller is disabled, as on the QCBs.

[...]

> 
> Have you confirmed it working on either of those platforms?
> 
> I'm asking because I get -EINVAL (-22) when attempting to enable
> EUD on the ASUS Zenbook A16 (UX3607OA, BIOS 312).
> 
> Kernel messages:
> [  898.047207] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> [  898.047234] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> [  898.047376] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> [  898.047384] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> 
> I tested with both a USB-C (A16 side) to USB type A as well as a USB-C to USB-C kabel.

That's expected, you need a debug-enabled device (i.e. either a
prototype or one loaded with a vendor-signed debug policy) to
enable EUD

Konrad
