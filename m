Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421969;
	b=lw0Y05IEADKT6iULgwGjW408GrP6dzIMnNVhu3PRjDCS/6HIWbTHwJ9nmJ0AWJODzmsB
	 BKpuLptCkR0xiCWqA0z4xoeBJNyFpjzGcowaadMYjAw0yHhB8+ezQoGZcehyJVF+Qu2T6
	 HSaEaJEEzV/PbxYvX1LU+CCVe+LChkTcLyDObtB2B2hjfgOt5R+ktcixPWaThfEIHzlDa
	 zkr1Lp25uRXEhjt5G+ZMK2h2uknUcWh4NE1vcaHqyXSe7GKlCrC9LKYDJfu1okBcmE2rC
	 heIHozW4cNuRx2evUTkn1keL9vzCzrDxKU/DZbOuI7k0cLbZY33nuMNgJL4irLBG9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
	b=RmFcVMxAtZeVFf3VCanxmZLyXtKiQDe2EU88mHQi5As04ov85xLDnsS/xaYRVAge9euH
	 A0fjLsYP2BLo8fFVmfSb7EOc90D60f3QvZjv+I7l4QVCW4vWwl8GZUKEmV3hwUezMOcJZ
	 cttL8wXzZOfGBH35Ai90xD0CB5XWUyb/DFkPalBcoKmJEGZDAr03YMGwHjL4hn1LwWydI
	 fbXgc18zAHckHq276rz5K2C2i8vDAG0G/u180rCH885B0a8YzMAKUWlU4owvlQPmahzCe
	 tcZSA4yuhMqr1EKhChoFO8bwbbglnVndDGrBedA/+Oq3oeRXl1BCR1r7eLPfNP3o/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C1A606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFEb2331049
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=; b=I+TKAmKFyGBLSqz+
	PCeZ2Hyk/ovYVyCXo3G9+5F3ngcgeJMoFcUvzZP+3IzSX3XnMNnjhesmEB7Yv+nA
	quXY6K3buWJ9ex+/xZOyCjFa53FwFOF+jco8wqHv2YW8jS/Mg61CTQzj+aoIhCB1
	V6UKmj/45hfa05aXcN+pWvzkyjVnLxgvuHk43/on8xc9oUzS4g57ViSeT7gIizc5
	A/kGHuIIQAPIj82Ym46ozTOyNsHlTxs17GA9WSbvLNgTui0y57dXu5badKlEnxbB
	R+3AVF0qHqgJUuHQrnUVR7UsN195FlgA3V4+QF33tUK07s/iyamBSZILcRPSd49A
	N5cDyA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53m8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2578841cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421967; x=1798026767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=g7I36opHX/d1GQZLvW/Danjs0dC0wnlyKcGsDaEg6UuIbSYCfzzIKczohrzIyvueO5
         BYJ+f8SCnVnlJGD9I2u6nuxuuYbXQ8ueg5zhbn2hp7/s3Ut94XDC+488Jz4QMCmkSiNH
         gXQYaatPyB80IfAU3bk0AcVvjaXk1WB+1V9OlxnqobfVD4eXGoCYsdAjUq7H0oVDdbX8
         Q7FYuPs082Yx5x3OOFvAtAUqNuIbC1q52EFabzbstPIzo+a3e5GdwZhdPT3y1mhKSR3o
         xRcE/QEjEZ8hTD2Wh2XUSxoKoryyGPxiA+QEFlSSCQJeLheyIAhlmVbAiZu3DrFNAblb
         /PTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421967; x=1798026767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=lJ54qL+O+SutgkTxZE3Nx56+vbb9RbWODY22/oSfp8vWb2DaVLgkVmuYFNj6f6T9I/
         h4A7lIBUvcPMkrBYmIscRNPyiL1B8dMvop5P+in1rA+feL+Cnc4ZUV1gc2iQS8KiAGnn
         QM7ePbGuwrYky8WVlSR6wTlgeuHzmfN+pWo+PC+pZHmDqMmrXmh9lfOW3DLFkSdrWsTS
         9/y+sS8ERWwBEuBxpJdKaS4JgQS+lzjZ9PPYIKkMwNiR7KaGCPQT99zUtZVQ1GsvgQlY
         aOBf5YNkP0zY8h7UdXuzIuOhb587+Rssgxv8qCUFyWjyn7dtPz8yF313c03W5SfgACQg
         JKPg==
X-Gm-Message-State: AB4q+uG6sB4nIc2yF0MR6jJeoT7zx3Wh7DrAwBg1qVR7DLkC75sQpRVs
	oIweSYHsU+p+TmeNmXDI1lF/TQY/nLVwD5LdwOG7yrcv3Zr27ZlnKJedAJTkazJZ6skmmscRXxi
	3coytWfKiSLdoH5IW3s0xA8CihKlY9MHEJaLDQZa0eRrMygmDsKqPqQu4AL6XH9xd/sWa
X-Gm-Gg: AZFdTZcGZrbOeHzm5uZ3CrM18tiIwIcv0peaNYrEyH8kg0pW46+fWojc4r+cIUtI85W
	E8tBC6oMV1algUB7ltlh2M1/44H3CIRc5wVb/JSLMlVvUJFFTb6HREWanoXpP2VIPGcsbIIh4B6
	nbmLzfyaB6qQwMbpkwEUqGerIjlA+lJZXsMkAUW42Agrwwww9bSKmuWLD/k5BbvUGIqeQ8vW8ce
	S+dcUYDXwnKGlsp+qxw7ufkvCssOdq2n41c5H/V7pUmnaElhZNntonYlO45Og+pCRWJ097ji57d
	UqFzPmpZovjG3QIqQznZIlJuLt33tj1+5I6tN+SvsYs95AnLgT90dyDfrNfp7k/VhUUELeAad3T
	RswltR1xrZMQHxpSHL8R0F2JHPQmohVnXt577hSoSBelo+WVw+Io2S2uoLlI3SY6ad36O7LSGXJ
	sb4Cm8kg==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651841cf.2.1797421967346;
        Wed, 16 Dec 2026 03:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651431cf.2.1797421966772;
        Wed, 16 Dec 2026 03:52:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm1801650a12.8.2026.12.16.03.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:52:45 -0800 (PST)
Message-ID: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:52:42 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
 <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: DI4leq1rpHjgInMFDhXxD0jvE7wf-9bx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX4gE0qift87ft
 KC7O8Nm2WvzmwuRnoIOK0dKfgzdB8RhKMmqxcsaDAQ+UP9m1GU1KAyK5XPbWjclj1yPkWbMdc/V
 lxcY8kMsgoOtqM4cd4QKzO/u9QoprdU=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227b90 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OAvgZSiY35_3xJJdquQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX1IXZEHU7+TK3
 LrUH9E4NqGlk0WsWFBpRnOvCo6OODzoo7Y6pcFJYoLNZBVvVYmiIkt22sYXbLp1zYceBdY2TP/f
 7QNbRGz/daKlPIMFgir6rX0ETDbBLELdKZipbeXnePeq8h1VVym1HB2ISZ5F/j4LnUKEo29YvVR
 3M4SsVyqTFc0L5N/U+d1y9PM85sP+q9Zw/v1EujjIfCOYnLpoZAUbC+osDudFv8u0OyoRc0cVrW
 p8xKUDLMclQf0awb/KoXCkqZO+ZA7OW89lAeWzNz/tXmDJO+nQNK9cVK/Nz4WbTHT5V3/xBQeCx
 rfOxN5F39djsxqDHHMKODkGPynwTt8NBXxwK+0EWLHrGSCq2uvSiXPHDudiyHs98CJEY9xKPF7C
 7dbhW/mD4P0erdZUbIvSAjKdZ3eezeHVgZGh/mCTpsLNDEsz9Os/0/TdWEHOqnlgURgGokhm1l8
 M269wKJoFqZASzbfz/g==
X-Proofpoint-ORIG-GUID: DI4leq1rpHjgInMFDhXxD0jvE7wf-9bx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/10/26 7:53 AM, Faruque Ansari wrote:
> Hi Konrad,
> 
> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>> boards.
>>>
>>> The initial SoM device tree includes basic support for:
>>>
>>>   - RPMH regulators for two PMM8654AU PMICs
>>>   - QUP firmware paths (qupv3_id_0/1)
>>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>   - eMMC storage
>>>   - UFS storage
>>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>     with HS PHY
>>
>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>> to USB0?
> 
> Thanks for the review.
> 
> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
> (usb@a400000, high-speed only) — both defined in the SoC dtsi
> (monaco.dtsi), with the numbering starting at 1 as on the existing
> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
> controllers the SoC exposes, nothing was dropped.

Got it.

What about the other question?

Konrad
