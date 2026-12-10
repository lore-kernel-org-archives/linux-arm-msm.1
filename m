Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892331;
	b=m37WrnmRuDPnlbUrxIbfkpBFKuOQJacjakQbRBH1klHyDmRWywA7qGUj7+j7bjOJADO0
	 Im3hMuilbLkZyVgWvIDQXi2KxnqcPT77TnIeAigHKoE7M7B6sp5eF7eIG+jp7iMFYVAod
	 Qi+jhWMUlTeqlk8i6y8ZS9ZZaJkCLUuOzKVCR6OiYrjwJalqTX/kSC/ZAePcGpM1QK/BA
	 9FXtSRZhSemZjwGRpw3yEkBUgJ6Z0fioCrmx7+iOASfvuDiPQ6h32eO44CON3Bck44xzI
	 bDbPEyBR0x6EXU+sCoq8CWf4mGNL1ZUH4YHAiT1Msll3EnC+ZUcWvWIsMgNwfDnB66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
	b=5gPODR7x8WEtv2Lu8hafAbZFHygrHU8FvYLE0GIUlB4gw/yqoHSMw9h56t4hvKPabilH
	 rkU1wHSE0QxW8lcRGmgLM8fbMRTW546GLD2jtlaPTrIzSvLDmO84q1APmqAS7prkrNsFU
	 gv+9BYymZQwo5pDYz1LPXrUGG/rTuNWsj5UNrYx2oxSYKX6FWoZTCdcpLcjqZdaw9f7KL
	 ZiR9NAi9k/Xhkddl32nwtDhp91kQInEGfOHKnnEq6JWumHzE5wLCt0/QBfN0BV6ApXSB9
	 U4sP64TvqP4e4eTp5LsZNazW72OGNKi1awC8xlAAdL1hT9uMrrcBX4K3aws7E+SE2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27CD606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NoGL097817
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=; b=QdehPfBqfV1Xp8xq
	kNjBNF9rnCMym0xMPiYNCTDAqGjf1SaSttXDtA1DEnDG8+Nrg5P/sAMSmSnO8Aqt
	Y3a89Q+aarFnAkPyqSpDz25f4UaEH5Z/yolJ1ViQKETjT1t1/MeDzhM2uaBAeRB2
	Fx9Z8fnLJ7ucr95o4livL3RqmNhM2iSqQcrZogGnOV/2BLjYdJj9NpkRY45CZNvo
	O6FEZ9qcIc9Dro118aiE/OHrg8tQc7DUQnaQNYst6OZlCOyoybKo26RivhcXsLvM
	35XU5PmN/3akiWbrbaLMZXAq4XG+gE02ZHe9bLoEAx9jwrqkPWwgV06EFQAUJ32I
	rIbyrg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngga4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:45:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so3471741cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892329; x=1797497129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=alAqriZE8xn+SzB5hCdGvkcRAndiITsh4DF9uU3kOWeVy1WXSud1sVTr73moZN+9iX
         klAKq10duRcTUMCz6LVXSSQp4G1o5zze0TJumOrVxOD/8gOdgx48zd9BxIOvK2Ng26yY
         rWrKsw7hjEnJuYRDHgSnuE2QbNtes37vyXRFzc1PKsYBy/yZu8P3nf1L1H0FIj6PavOx
         G7/7qmVEZFP6f5Rpa56TLDtt67JJknq11t9IC41E6x6WId/AbOdd0s0wVME98LHKPWrz
         DHv4n8Wp92fcHJVKbpiN8NIsTgDtdf7mWEAweXMLdSY2TC+wtrhzRRHMAp48wJ7AIma6
         e/mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892329; x=1797497129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=H9WafLHeQodrQ36/XZxHuhy9prkyI2x7fwT3IOIp0IN/nCI4uMCsPT35wV9qKfaErL
         S2aKAb3u2XLSmoZt1SiqI+4rdVwgFKMO156Nyk2OgusvrYyGaPGwgYjPo/IDHcl8MnOh
         NND7mkFe5C/3LMN/M3YOiM6jOi1XVDx1ZCKlnZaU78IEe2XxAMYZ8C845okdZNSEB+87
         DWjwTQ7beONuV0Pa1dal1CFMT4L4mTUknHr32xdSZZrLlXmWpjDrd8XrTIYCaLNvsVbN
         TQGsCmX4qZ8dgFR1x5pSc0mGL/19lws1Ct6QSQ2bogM+pY/mO3MYxzWqyHoYNu+T+KOn
         bKgg==
X-Gm-Message-State: APuU4Z85SPIIQPi+x1ysa9brRZqVD+yUlQRZCEIxuigpwDc2CHcz4/P5
	AqPWYmlqa1a0fBS22qo6YgpEkexMp1MmwfmxhGgILm9FMsSxjbsAdtRTALnH4sVYTk8uhK4xb9D
	BpWci/61YIZjuCwbCpA6kkeGZZ4XSEiik98HBOELMr1Xzam4J/cqwOSTJ2T2nFnCCsNHE
X-Gm-Gg: AZFdTZfGTF/OGMyKuoDXWVAPfPaXxRCoSYx5UmB5Nr2NKvk3kl2StI9VG6KnbZcmPUT
	6KwzLj7rPFZYmID2wGRA0OPLm7XZkrsnGs8BlFeUE1q+cb2+Os+fJZrtsU3bB/3rDiERF7MMtpm
	Crwcy0zG/LlERG7bEYg2xEI3AekxErkBB1O5zvg2+b60iSmuM7p2JTyROUXnDbd3ygN6IAb9P3l
	gDbOw8f84Zxtm9t4mnBPojhvJJu2b3GKTgMr8ATsx+pNoD/BTzRCKF7PjwW66/Co9rd2zo+rbnO
	Qhy17cTc1LJI78hGdS1WPX7falMCkj0Q09jYhNIv6MYOl/4nhCsoYajHaRj4TN1B18ixd4i6uZ7
	K1XXKhEeE+wes3FzJxoYMBACeg9eHX8E8xw4dSZ74SIlWrAcIcNdo/kGjAjnXbn1xYgvS8tk=
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527751cf.2.1796892329224;
        Thu, 10 Dec 2026 00:45:29 -0800 (PST)
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527281cf.2.1796892328576;
        Thu, 10 Dec 2026 00:45:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51ed2sm162610466b.60.2026.12.10.00.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:45:27 -0800 (PST)
Message-ID: <00ae4b48-28d3-48f2-ac5e-d41391e80ad6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:25 +0100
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
Subject: Re: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        kernel test robot <lkp@intel.com>
References: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QKPjxBAWbIV125INi980kHdTmpEHabIC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfXyng0rwcXaoJ8
 Y6FLJbNsz7rKxHP9glF0CaoNEaSWTS6PGN1IRJ8tpwHW5Y8avrpZBQuFiU8Ca/a6W1jTEPaB1qG
 rMgKHpYRDbdRBuFdMeSgRsOIK+Er7tRK7UnQbCZbV1THun2t3e1l8wrFWKEcZvw9HtzquBgt2cY
 FS1R9+uPTTRb/l0Ts9sB3cj75W/6Rc69S3reQEztK4kJkm8r6n1fAcwoG3qgNW4OUx5MTji36I5
 cwXJKYOSsnKEKRHRXK7sNrZ8GqRPe1xlzd2Un7rDmzAj6Jk7ntx5QBo8/DnCZ0D1HyFYSd9J7N1
 PAb/J1BZT1960f6VjWp+TIqZp+Jjw/FAjerlKkDzHfhdpZ3khdDaUFHn8jc4V2cbJ7iDSj7PFDR
 6iWe1wfnjxpo9XOBlfBttvfOk1RaozTHeEtib5dB3M5A1KNdy/MIVGzPMG7NuL/XROZIUjvVgR2
 TTuSHHV2nxQMR2xMBdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX4F1zoPdnFbJr
 LyBzOB/xDm0WA5UGg1YOjKqQztbqvOl2lN1xUH2xx2NiOZzOhLWZPn+QxDvgZjYE3KY56vHCOPp
 Rkj0E9l53Y8X92XO6YDhF1GNFL7Ilr8=
X-Proofpoint-GUID: QKPjxBAWbIV125INi980kHdTmpEHabIC
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a66a9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=Lni4-G4XbGvgDQ5KZmoA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/9/26 7:31 PM, Bjorn Andersson wrote:
> The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
> to report "False schema does not allow" for the Arduino Monza
> controller node. That node uses its default pinctrl state to
> configure the host interrupt GPIO.
> 
> Drop the CYPD4226-specific prohibitions and the explicit pinctrl
> declarations. Let the generic pinctrl consumer schema validate these
> properties for all three compatibles.
> 
> Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
