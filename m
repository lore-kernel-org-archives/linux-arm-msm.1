Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667057;
	b=H7MrSCzuRgExkf5vzV0zxyS9i3Ij6JauoKGz/W6EKAItqtVdzy7CuerJ1b9Wrnn6PgXs
	 KT/z3o7r6H/bLrjTHCKWPU2ZCNgoMFyKn2wKSW54soMFHlPSeVQyhWsHir7Mkfrf5rGDa
	 hDjshssQVvWUUBqyLY2MACh+U+8fztB2dW78rcGXZQCJwdteSeRR96dyiwL4nbtKYK4y6
	 y++BG7Oh7qYIxHvyZkcqTg6TI+Rf4jWCakJJuBvKiuwPFvieKqR7Coyd4X+F/Y8u2O9Ee
	 Omzj0gcurhg2Nxo4k74hIoGqMduUNF+P7YfTUJ5z7NEErf7Ykvpa9bhxCuTzF6vDT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
	b=YMPMY6aZn3t3sPC9iaHbBViF5IRkzQCj64d2aNr/XOkniRuQiKsO9K2PncDElnHXBPvJ
	 3YkO3okJZtvGG+DJwHqKErTPchcK0qbyI9+nFdv+KnXTdu5bEnrj50t2w8Zsxt/SOTKsd
	 M8m6F7y7khuIJduMgdRLjLIwy0MnVaBCFUJNv8ORAt+oaObDF8pfN95KkUEVIjm8QdpK5
	 dbcpoDxuMD4112qZWtqqxsWQrbGMMAw41wjTM/L4s8GFS0ZojPqTKkzsv/YfA4O7iJigL
	 b1aLAYxGxVuUWJl7BMG7trW+mRu0DAX+JYkptvuy3wsV9AvWlw1WiLIFIAOhg7LQv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqrWz+tu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFofkpSL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5080606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 18:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5080606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqrWz+tu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFofkpSL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV6eT3215854
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 18:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=; b=MqrWz+tuJkEZ3ddB
	4fw2kgQRl6E67T1EKwkzqHi0vEnFThlCwgKzjhfh2os8mfxoCgWXLSi1l9RtjLR/
	MsXk55aHkLHBIQtQslibgcGq9g/DO055yNshjDiXElAsZzP8CiB18ffxzbLS0Uso
	YdI20PprnMTU+3L11sbmi77GVJaUuiNsY/ZhQ2117q28RZmwWJ4XM4nRiPvcsopC
	nrJdI85EnAfWTGVaK3sqJ5SQF6Pb8G/EerZOOyFufU6h/Ik5MoNlwk6WhRxsdBA8
	gnBV9OAJBR8KzqiLkBqqeZtqXCeO6MNsvOiGVl0J76TB8D9ehzdwdym7RjJPSYZn
	1XjSaw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u9nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:10:56 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so534741285a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796667054; x=1797271854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
        b=RFofkpSLVYKyy9kDphbE673mDi3/hJMAtkmn99PoJJ9PyOh7KGBNQg8ocQndKheDm+
         CpP9rAZJn5R3OzKbG7Pjnseol0XjN7HvhefgcGo5hDbmagLvLd1Gr+ZDA+aZthEpnSTO
         Ep56dai8r850k5wOyt0Zcb044ftZHU5cm4fGvXa0NSmHgQEzL5pY8+czWwp5Mw31gveL
         W2Barw7yT2ts9pdhXyzfXNQAtj/dQFtLdMqaT+idPtfMN4tozBHpRnewiNf22L5fK+8h
         3+NSPeLUBM7U6xPvN7IjjAiY9do1ALV+g6J/ozuC8I2183qxhfaxC3oNd0ybKmiAJsbg
         AJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667054; x=1797271854;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkIXlAtXmYd9AtvK1AGoEMVPbrBK71x4zkcqxtrks/s=;
        b=NKfX7NFLW80TWk/1UluAGgAH++9I5NrmtmLoIAPrIYME2RD2RzSp+FdgQTZ00tqX0e
         q1D4U/sUY5Kyu6bAhTDbjOGPF0QClDFOUu0m7JxpRmergPzb+/NyrKmm04v4qpyeSux6
         3VlAGofQwcjjLu+osLcHH8Fza8pkyuBvT84VSmQdiQ8Xz7bEZcaklA6F3lED7Ovo+hl1
         d5vlp+rfqu34OstAn1rO938Jgi8F1WhXSgETbKKux6PyVeI5VSuu4mPu9tu18xrRNCeB
         4e5kGQg7CwlbIrh4HZclKAgoIKU6Pv9upF3T6+LNk2Kb456C0RV5z22jMAUeW8PuYQAk
         kM8g==
X-Gm-Message-State: APuU4Z8TXGZmoTCtUU8xda8XdxG0YcHb4kWr44+K8Pw1AGTTTxsk5it/
	n6H6oEU5exMLjgS8nml8guFbfsq4DCOXu3ZWM/LExcJU+CUsCfuP7DjpuU97cJs7WCM/P5ebS2R
	GRb2XWtsde6XcDW96ksiONVLlj+mNZFZ/xuLmuJ0zvcPMAlQ4++n+bfazw95F1V8VRO79
X-Gm-Gg: AZFdTZe6xTphm6c0CJCmDd9cRVwkhOhtbjAvmUU+0HjUsR8cdsim4mYrTNKi0i0Pl67
	NZRLx4sh8PWHIlTRnrKQRnS3tr8WcZ7fSvFOud3SyOiXQJ3WlJQ3c/2T1QiBkNNmxenraH+Tjjq
	oqyD6D7pBz3oDz7kPdBttWUNxqQuFanT3hpjHdmMIu10XQPoWAtnByZLL1AmPA/vT4kcQTKuK8Q
	wtk23ksfRNvREVFrRJUoJfHXvaJhuRhgjYKs+8N6dmRhl2tjVfdD8Jv33cASYUzqQjWmrcdNxyS
	+Ap2cAtor/fYYQvPxKq4dU38q55W7BTBLpOzXbEZQfDigOotEWZj47zA1vZ+k02WNR7XV8rNKFs
	IBsOvPwa60DPLV0P5F2WM9MDMILgKwKLq2IyBdY+/es6KLfa6fYFigkxN2qaAOeDE2Hk7qX57BW
	1CM6my4Gnn7fwMgFQ9CQL6tt1qHdsVTDHMEZGP/bLxm/7+I7+C5syuhdMTWBAdfgXAuntw1S+cZ
	4UqZCqMSF3ZjBXVIclZDckXveNgNnZPBp8dn2+pJzs=
X-Received: by 2002:a05:620a:370e:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94a82f1399dmr1763519285a.81.1796667054044;
        Mon, 07 Dec 2026 10:10:54 -0800 (PST)
X-Received: by 2002:a05:620a:370e:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94a82f1399dmr1763511585a.81.1796667053529;
        Mon, 07 Dec 2026 10:10:53 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm443543266b.42.2026.12.07.10.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:10:52 -0800 (PST)
Message-ID: <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:10:50 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfX6Dt6w1qu/zv/
 lwpkTNvuxrznGwoABCVrOFf1xfNwfc/D4mfh76lbZsrbnyUPK3XaNBBa5+dmG6hsjupMVcE+jaO
 u1RuD+kX1/Vw67byKPGuEBnsm93VzxYKs9hmcoxqtxJbLqyuBbGJ7YxlpFXMH7GgdXF7iCSn8Rf
 Frn3BicuYc6gbuifhx9tUP29SWp9iabmLvUZThDaQ2xjklTp/Yn6zgJBR/tNwUeG+3+7lbZNSjJ
 s0FWdQvY5E5LeBkwWKrWIV5EtDJEqbPlnHJighg5avmpBmxqSrKE7wMt+tn0jqCxgU856y0DIEc
 hDqJCxG5uqdWByxktt8HrJz3F+DbwnyNmDrmMSTvvKaV93tyhgGCy0H3iZgChQ7TziRPYXd4X0Z
 n7BOI/AXv3K3aa/3MMNcCsMcHQTxuKiwEOel/dQKHj3LQe8/y9AEvDw8IoVFse+9fx9IAgJWYVy
 67Cl48DSZXrqsEfUlAA==
X-Proofpoint-ORIG-GUID: 6gf0sCKf1BT_JPb9_XJa_eQT5oFzwLJI
X-Proofpoint-GUID: 6gf0sCKf1BT_JPb9_XJa_eQT5oFzwLJI
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16f6b0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7q6N5xKuzZSL4b6xufMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfX6d5IIpS4W8h3
 sL5bjkBsMWikvui2ZDsy4R9RAbpgurH9rowVxXDS0CdUS1ORW3kJHNI3m5thwYRxXuQtmMoMJss
 MYj3HcnkoIIDm5LK4mKXjdWP+XWLs4g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070062

Hi,

On 7-Dec-26 16:15, Konrad Dybcio wrote:
> On 12/7/26 4:15 PM, Hans de Goede wrote:
>> Hi,
>>
>> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>
>>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>>> it with the PCIe 6 Root Port node.
>>>>
>>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>> ---
>>>
>>> [...]
>>>
>>>>  &pcie6a_port0 {
>>>> +	compatible = "pciclass,0604";
>>>
>>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>>> unknown reason, 5 and 6A don't
>>
>> IIRC doing this in the dtsi causes a wifi regression on Abel's
>> Dell XPS13  ?
> 
> Huh????

Setting this compatible changes the pwr-sequencing and without a matching
M2 DT node this may cause issues.

IIRC having the compatible inside the dtsi has been confirmed to break
things by Abel and that is why it is not there.

Regards,

Hans


