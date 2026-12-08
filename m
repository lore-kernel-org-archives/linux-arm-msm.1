Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734719;
	b=PZFVlYyd1Fdwy/Szzm+GRX0QI2/TN2WyLJ5bpiwwSEELPLlgfXMT2yZOVKdMGd9Bu4Dv
	 XwSGI3lPAGlq5WBeb7Ad/4/Lj/s2tsLLJcLc7vPkCTXiYhqF3mP3+CSz1h2fGi0cVkLYr
	 RU9QaNsKDCF//hM98h2GI0S1hkMAJaOO0UqUvxZkiz5k8BSQ+rB/EdoemeAoE97D0Mgfs
	 v9BYgrmNGcDruDHaK31qBUzInUH21dpaNFKQ+D3F6v7n6hpkSeGH7pjdphUxzKNWzPeHd
	 /P8NLAXeuN9w2ifu770GBwoT2lDTZSbCQCoPtvKBV+Yx0LR06mK6WGhkE+IH1gzPg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
	b=nQBj9BXwYgJiFsNWONOFVdhUdlR7NvHikdpV4NWT0VpD/bAzENUB5RJJfFVjpqwI6fHT
	 2iOUMUywYMNuozhtcXNVm+LNN1Y9V4YrXjTbCgZ5sxBTU8uVkukv9ta1kW57WhR3JaOt8
	 BqifLW0XrKf+kZe+UcoLwHK0/ggIB+ROD0FOaV6yHUngOzH2EXQRiFsmiAiOa80J9v/ZH
	 SMP27qZl3eV9P7X0rp18ol9H7ldt2myEIjFq5c/aenRRV/DqYCYPa7oKpGofBNyd1Srnr
	 15/HPxK+YqotGicX+C4GJtUC/QjZmx6vDS+NGDFgu3/wTFEpSk2C9R08xVSyYZBGBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C611E606A680
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 12:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C611E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQG8A2188543
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 12:58:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zJGGBVrzb97jQcMzJIciQ1JE
	qJL5hRpix7UPnViIeps=; b=b5QcqRjTmIhmMWdyRfeYwtHDlKnsME/jsZ9CU39Q
	IBSwmCEawuDzAPgMQfVCK540g6iz22F40kUNCvVRLMa9oTJIIDa925Q0meHPj4fW
	rRw35jnTMipzwyZ+pCdylDYwew+7zIkU/Ez+lpSPVG9cKuA/mHBy8YrDfZWDg4uk
	eEy3PqO4yYM//1jRSpHmUZusE0XIrLtQzCXAjqzryyiOanpdSk1l5p2QxCBFkSWf
	xpZO5fqiliXtVBIOZH3jWiLAcIf5R+JzgVqG1e3SWZC8NcYqI1ToJyueYMI0sNEZ
	OXF3G77SS77cBuAX5Hw4ekpn3Ojas24DdRxhikB0z3uvBg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9n8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 12:58:32 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99859876e19so706109241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=CmbMhIn5lnXM2sOdW9MoPsqmhrigzIkPAkCbCm9eHI4doWdOTrS8mT0BxeUFM3FF50
         bv0ih+iNRrZHb/r1euQy1vhPqV0CENQjZQlRzph/xLrk5znUxOz/hyZfZZLqGNANvktU
         0w31MAdODuzv8Y9QTIftuis8/l97nuz3quDPPPKMQlfCwOzeoQW0M0LomqJ3zY6lW40N
         BCmFvXMJE5cHNI1CYGi3OmWWzdmDtmVLiQcObKek7nxqCaRMQPiNXnD6mwwMqrzDetSf
         lqMvzDZaiWGLbUvymiFLWk++y4b/dHRQFVlLuyyECM9/RQuiGpFpjtqH+y17mCmyYa6g
         aIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=h+WrXHC/ZDfqiU3DpYm53E0GZY2TwCADgby/83T9nrNs9njCoZ7pLZpehq2v3wSlhT
         wnHfVP7yRaIgrn6wq9Sih3pvmKvd9RClY+71xZMSvXNfz9zFVtl0qCTUb/W6kDmZp88+
         UZTdLgjvxHemakGPbNwj+COe3l/x16lzD2z2c3RxNBrt8pczMFKgAidqBSNcULH0QZaY
         I+3x3cZn8pRBjYuPcosaglb8X525RSiM7ee4P7Xpufp+0wYB6zf0z0FT9pFy0jqp9tMx
         EzVyij3DuTHZk0KMHb2RaWLmo8t97B2yZFPpWuUd80KG7/DQgzTguLdEWcTLK7fDeNll
         K3zw==
X-Forwarded-Encrypted: i=1; AL+hErGsZEGdvhoDHEIcmR50WO905XpW/ANyb7bFC7uWId0DkqLoQ3Fyb1XjOLsd9ew7NP/o1MXrW1HGgQTbl6OA@vger.kernel.org
X-Gm-Message-State: AB4q+uEezOp9XR0cgBvKI23jg97BlWzec0AZqkpajicSxFHNZialIDTa
	jQ+8h1TWRXYT8C/Fe6B9rNBoBitwK/T4Ti38Q/e/YbW9hEqRnWn5aA+dvbQ2viudMpry07qfnBL
	+cVCDxTPa5hAufukgpLLHC2Yr6VMbGamDnASpnY5gBjqDE9temexlWv0BZQ7B9ofsH/2V
X-Gm-Gg: AZFdTZcE+lYwGsX266Wx7pYgW/HIiRiJJ3UXlBOyJpxU+boxnrtDvMK/Q+9p8O1tUQk
	tamPocCNCoxWPEWlBmUZSgGVPLMqzJ3HNH4dirHeVYKkVV9HeEZW32dp5uuhXAjjpvQwgyRZ3UN
	SAy8qeLXePIA3JrrMQnGgTIfQ1OdIu1BEfZzJy/a5ipPdbSS+/Ji7AA165lxSYzXiHZCVYoHfZ7
	WOXDGJgahtkRriZoaJTsjIhn1gCob5gLEE18dLZZ/W4Td6y1yH+sjYkJnTF6yzl5IHFo2FQ7dqm
	DaHXdvgiTK4TtfICsPNNIEGQdCHJFtweYVEsGLrMKl9/RsrFQ/SsV5LZrm5obBr74vBT0zGj6rz
	6Q8F50fuJiRYv8TI4rmzWe96oZSonuaYrLhyUn+TcFydbCrkiXYyIoY9ZhaIR
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998712137.30.1796734711330;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998689137.30.1796734710614;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm39787731f8f.9.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Date: Tue, 8 Dec 2026 14:58:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <ll4whotyxsawsq5fcypcjg5m7sbpg33grl6uglexeiqyqhvg4t@oduphhhtefj5>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX8PZ1UHISZ60i
 9Q8N/uFjUPtwUMMxrJ/26HlP/5cAw/6N35gQ/+JFdxtvQr9Y0I50UL4/s7qsPZI2KGx80Fv2wsH
 aJnE5SzdLhgLHtqgANirP6P+QgdnVvPOI6e1juh4+7EoXe6A87ArDhCT5Vdl17pyXVOwNtnhmvR
 tOn+6c/bS6k3+wJubJ3I9R4VjUutjuyCbHSKdhZoPRuU9ze/e0Wib2GcTtWBqwqdj3i+xDEYdwz
 1TtqH3Bnb71/jWjMwotzu46pKFBIxuyMoLJ0jonHAXav6XINJmlCbMWaWvHuTowRMTKgryLIzYW
 +HjFm5Qix1rZar1sREK6xAXe7XqrK8Wh0dWARCYY12kY/1Hjg+8ctU6ixAjyi/+jXR7Mj3mpIta
 C6IK/yhXRD9t/TO/PvG1mBmZRepI7hExz3cwD/emPGBS9zRU8Mmz81dY/v8GFredKymzCuu0H83
 uKgUdpQQPZWSwRVUaLQ==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17fef8 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=TtJGJgRM3qr-9yLlEbAA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX1U+grl+jYuL0
 5B1mURNIME+2bDbHGZiRcQAWgkLuvNvSzcbLohrakauG9KlAkS/IZe73AuEG62oCCLlDjWWcMR9
 1lffl6aS5SANTAvgGupC9fhbaIFZJDs=
X-Proofpoint-ORIG-GUID: Y38K5F2WJ7HWfd_YQpsS8jakHDnfiUCS
X-Proofpoint-GUID: Y38K5F2WJ7HWfd_YQpsS8jakHDnfiUCS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-11-25 11:17:44, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on Glymur benefit from periodic recalibration to
> compensate for temperature-related drift and maintain stable link
> operation. The controller driver triggers the recalibration with a link
> speed switch once the temperature change on a polled sensor exceeds the
> defined threshold, but for that it needs to know which sensors track the
> PHY temperature and the drift temperature.
> 
> So add a property to identify the relevant temperature sensors,
> 'qcom,pcie-recalibration-thermal-zones', to PCIe domain 5 pointing at the
> aoss-6 zone and to PCIe domain 7 pointing at the nsphmx-0 zone, as those
> are the zones whose sensors track the respective PHY temperature. Both
> zones are allowed a drift temperature of 25 degC.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 65a398c0a992..6fb254abf81a 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -3127,6 +3127,8 @@ pcie5: pcie@1b40000 {
>  
>  			operating-points-v2 = <&pcie5_opp_table>;
>  
> +			qcom,pcie-recalibration-thermal-zones = <&thermal_aoss_6 25000>;

Mahua dtsi removes the thermal_aoss_6. Do we need to use a different
zone on Mahua then?

The rest looks good to me, so:
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
