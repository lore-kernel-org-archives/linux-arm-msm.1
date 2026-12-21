Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829069;
	b=ry5LSwpH83gGAkpkBSO05tNU8ugqbYkIQ/kqjQ4HAzCEEpaAnOjpZtpBNsfOtZWSK7EC
	 wlUb4XXry/8zDPF4/I/+dDElGoDYz4tqvjlAeA7bzhrXoPzjrbJ3vkAbOdbQCTTIiCnMc
	 032kar3bkJjQdHZF9AnpNozk5Itsz9AfOcBTS9K0mb19sOafPG73RAEn9rWd/CU8sMfH0
	 ZQgodbaC5EqmwDxlfw7qE1+jA9QyOixbOm/HMzNO8h3oJt/Izr9eFzZKin2qYelIorjyT
	 +j0XgVETRLQnopz8ycGqXWXzWkjOLBVb/AH3ucTzXXPatZzsArdSrJ/8zf3W7DqRD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
	b=I5iiAmYuu/nT/488nGCoMwJ5VssOfQHjPJpgUUQAvj+vylzIOUEmb+2wGm2qUtuYSCGi
	 dgB5FicNTdW6o79qw4F2d7l1seDO7e/JTw6JONzkRalyMlahvuf5r5CgTrjp5IYpcY0yg
	 avOAy4zpimAyBtLdme9lWoxh5fwlcsInrxXl9ih2+aEEup878OWW//CclOnA3jit67xw8
	 BiNtMRsYvlNL232b6d8WPDMPEMDy6gaERpZ7H5o9ZDfTwmM7r1uUDK4fIwozXSMfHtw6x
	 H6tSGtLBtmp5mXjn7G1Y/E5YCwfe2X9jXyVt83gj6tt1v8wXFGFUXS8SyrfetskSIRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F+p/YHdG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19F0606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+p/YHdG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ao7J951680
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=; b=F+p/YHdGuiZFyas8
	w4HgpLmJLjJYH8utAS8fUjQ1qTrTNHQLkRYACBx9rKN2g8pkxRqjCmvaQo4xnsNH
	aWD4zdkrI3E3+bUcss5tnH5BzPim9gPna5NeF2hTwjrMCRvHj4uxCJ8uK6kizOhY
	SaM4aWjAMIeGASlgZptJ8BdgtNUxq9JXQwrrzNrPY9cnlq6lXT4gMrFDMI9V/hrt
	zZ4VXrIKN8EOS+BHzsId2iMbQtxkywO4ejdnu+oaS6NCpadMQ/PQn9UM0wOkiI5n
	36sr2k2INpDYoJL/uJsr+focLe7IAfyQrZSehGeO58YUmRe2d6smtIRnF7eNF5Oc
	x5po4A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mk2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so222051a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797829067; x=1798433867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=GcOZ+VWL4b/xieFd/ekZFC99r2HB500ILNnNWHy8E5VcxHk4aGVVgUa7CngHTC34ut
         bXZoZg9lZPT1gS1tDyuFhEGB6JemxaKgW7IQQnFhKoRwDD51i7WjezdG0VpL89XMv9c+
         Vb1hLdM9+hpEbhTZkDkUdTLoJdtRv+UttBjx+acw4LlgfNCxUpL49E1kd8IYy5zxcnEF
         CT5C3M5/nVMVEMwS3IE6AL3CLVfPdYIxmzdARG6QgGiZCDtfKfCr/JtcVKCW+js0X0oS
         E+/9+tU0EYLT7CWF87hUrfFHtXjpAeSRYgk047hPY4ZoZEZGfit7EYEEABYzu2RKo1BF
         aUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829067; x=1798433867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=pq3UaHgg+bfoxPT54yFzaelotcfuB7lioQTXj19gsg/n7/4kNo47oia7m1kLxidZ89
         meLnK3TSmMiHn5wRELLQc3HI7i6TSGHEaoMBOC2QOtlFPYrsZrc9Aw9VBT9RfhqfzzYo
         6AOWvP1vQNa2fFq7OAqmoS9MXlWFGymjjEi7iU2LjyPOfjJ0/Kmq2rtngLgh2Rfdos1w
         bPhgosLey3VkVbCsMHtwiihgkvgqRAZijbI2kKznC6tTRSayejJQul2+rySDLKy1hqGw
         TAzfI05abAT+/oOyqjWX3u3c1UtME+t1fKkez/Sg1sqM9DGmMwhQ59ZjoFGX34A4myUH
         Ct8g==
X-Forwarded-Encrypted: i=1; AL+hErG3+8NWqXuWR/ek44EIDvat2or/KY6m696SzyGk/AQpMpBiwa7w94Ire4QSwQNrr7aciwlGytSayuWMdm3k@vger.kernel.org
X-Gm-Message-State: AB4q+uEZLt+LS3yT94qcXZSDLymV2nvthBzG3/ISyJapjOP6asKheqFD
	Vlmp77gjWwb7YKXL6yVdwshDXpZElOZwoUKE449542fAseUxM2YeeL87/YaWpzGSIgkSkJ85RMa
	33xGDM63Q1eaRTtFT4ISfOvg7amo1wHedKYRnwdWJn0Y+GuaKxeUPqU9nXLuK8n0xWv3I
X-Gm-Gg: AZFdTZfkRpbS/PPja4Oq/Ddj7Rxg37wgznGhATqlFQmkNT+4RiReUN+posydNMTjy/J
	Qo3mH+E7AqsExDHG4SJqW7HyOkQpc4mLdYQYRm/BVoKFN/qVLa2ydlE7HGygWltgmHzgI2iVoIz
	4PDGSeoDlcvha/kgnbHEqt/Qdwweyja7fmafFrtCid0W9cTGmCv5DlQMhe1ZpmoCemBg7Fm4jFI
	Lacx72gwVDy4q8lF5tz/BM+qsX3Mp4fbEbjfxBRjehrMT9iZGSCcHgtPq0RafAGRomG76PeB+vT
	z1mW65oicIz3R11pIgpDxzbjb/7Hl6/40SvPwKkHW9QdrZxQDEr8vLRAjp7vDVoIzWkNoliewd9
	tz+fLab3Ob2C8eBkr3P2efCoiAg/QLkYXoWtK8GARzQL+oPGOVopGm5WzO9J79iHMNzqm9PET/L
	q/kvHub5hVdNLr9NhIVUywddv3XdLKSB9iC+t5XUYw2pkUudRB
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919557a91.32.1797829066814;
        Sun, 20 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919518a91.32.1797829064831;
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm9371820a91.1.2026.12.20.20.57.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Message-ID: <182f2186-36e9-4718-8f52-5f8528298f32@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:57:39 +0800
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
Subject: Re: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King
 <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261219142621.37f6c251@kernel.org>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261219142621.37f6c251@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Kjf2-4cRIkva-TqiCPlIYpkNBq179UTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfXyt89icQaAH6I
 V3uHRXsYB5IVTlK1j4c0TEOoroscr/ybw/S+FIZr0jAdvjELwdZG0a+kP+8dz7aVvBbK4JxxON4
 um8Br3FZ72DkUMBrDjAakjhbsXDNMs0=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28b1cb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Z36gonn0r07qtq3M3AkA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Kjf2-4cRIkva-TqiCPlIYpkNBq179UTn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX2mgOVsMHHVI7
 t5PxT6o60dZyHGneBnbzjK23Iz6mX52EsifIVPzEhwDrPNCH364u8BnfroVKwB7Htc+iD71FMb8
 raPGBliQNC3PypsykaFeYE1XosuRSh0KAC4JaWvDEGjGe+jJ1a2RqWpQSxacaXtXb0L3XQv7ssQ
 QPCIZZ9ohBzKBOXEfYcuokgbYQeegkwtDh9IIdgBtfN1GDY1kgCG/2yKR65VJMln3mNRS/50pK3
 F8Pas3w3uDPSayVL+cTNcfJFV2HyCnEEBTcL8zPliPV0gfQFrpss8qrs7DWj8L5+S/Uwuhw1hGD
 KYRW8iYl5l7X7QrEYqcSAn8prVIHBn6NRekUHykOfXBWLjL+Hj0ViNNcAeSTZmSAHc178NZ3lBp
 V152mmmiOZTGU7UN2RZpK4kXcT0z7S1jb+9LTVFp3+ntKBCpqkgJeVewkVWAeW4272CF+vr1nJw
 FXIHvUCjhqLuAcLzugA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210013



On 12/20/2026 6:26 AM, Jakub Kicinski wrote:
> On Tue, 15 Dec 2026 02:15:07 -0800 Luo Jie wrote:
>> The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
>> reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
>> register window. Each 16-bit register occupies one 32-bit word, and
>> bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
>> MMD31 and two debug ports) while bits [17:2] carry the register
>> address.
>>
>> This series adds a small MDIO bus driver that translates Clause 45
>> MMD/register accesses into offsets within that window, so the PHY can
>> be described as a normal child of a standard MDIO bus. The PHY address
>> is not part of the window, so the bus serves a single Clause 45 PHY at
>> address 0.
>>
>> The controller takes the AHB clock and AHB reset for register access,
>> plus the system clock and system reset, which must be enabled and
>> deasserted before the window can be accessed.
> 
> Please repost this after the merge window. We seems to be missing some
> acks, and it's late to add drivers / kconfigs in this release anyway

Understood, I will repost the series as v3 once net-next reopens.
Thanks.
