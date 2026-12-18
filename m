Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588381;
	b=XySSw/0Zperv27sIKf4w1l39GAtLTo8hF2lJcJqLbgjNdrNygweVRPvJNorkLvO7CozH
	 ibOv0ZyVmtuUFfvgkz/Jp65X1Y7EDdXSadq2LD/Lt3lVClSc0HtQJw/b1rTmu+yopYOm8
	 cJQ364+pkcGgLKUgp43mRqCAkhUUloiZgBDlsuCtDb/MdijSfdaRaiZxFExrqqq16yscE
	 E5oRCLX24G6ZrPI2YpX4B2rdOUTYVcZdE2sv13yf8kDVQJ3nAg0+RxY6jnlNPyDiiekGx
	 KnZmzPTfzsVa7iFeAReYKSoQnSHSzRVNTbyIshBJ6dtKB1kgVdl9XqKXx4vGWYe0K4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
	b=4bcr4fQclghiAGKgH8XZ3tZiHlIV19KO4lk/5RN1erdGBbpdoaNHp9DvqgZgnnz3apGp
	 8vPBJU2k7MHSiTykzMra9zr2/tk0vJEvV2clMGlTY+V5ov82hT719yR9XggbrpChmYslD
	 agfyH9K69uMsAJq8a4oX6ymx4BdXGHkveUi59stV9nhkDEpZFMqpFHJuHvtDnttsvqVgu
	 zTnGKZtP6aQClbWEj2CYWrGSqWBJ1TQ2JmWS4Tgm8WhvGBfizSJoIvp6trFi1SwJfBIEl
	 K8FPA6kKvTWOxX9sazQmQjDAY1tQapFnGtdUrEYpPHQY1TOQZnlncibU9zrSBo6KGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W/0E0rQg";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB82606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/0E0rQg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5uj2852272
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=Gk1zfOxgAPj9cRBO
	OfW2R5mIOhQDTxkEH/13rxVAfCZlZKtLPDUeIGc7nUerCeSkSPypqggJqqYTLTFf
	Bru/rLnFFIatkf6yi+Z1tXsbY0x1B1P+yUepOJfVC1n5z5EHYwTTAH9WwNyvPVbx
	q7Hi+o+F/UYmakUIKABinYzVyIACGSow+S9GLA3/x0RTwgiGSwuvdT7oO0qp1KNR
	XYLzVvQ5CBrVe+AT771scYR9yZIXQ4rvGh7vCobhtk1uTLUmVdpc5WaF45MKWUvP
	NG2b5zUOrcMlTFEagwspKPn3HIgIAQjwNSbbh0+iyLA7K+6K7PJPxdePRmIK5WMK
	dOzC/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so47532785a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588380; x=1798193180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=W/0E0rQg2m96aQOy28JqU9Rs2BWk6ZIUmTxgsYTS/UyVfcOo8katN3ijv9+I9/ZGF+
         AmMJ95J5OQvLUaPr6id7JpGftWXTuPzTLV8Y03Bvy6XfYjDgEm2xaFgXEyHRBYMbn+D+
         YTegC4jTuOyZh9ReRqtBvsPnDrk1v/ywU54aILeiS08vfXdsyylI3z8JMovA3OLODLde
         muylGMeFVZEY3NpMnpuh/vMrpaoMDv5H3dJfB1SibOh7bRvVdkxlqjdag4sHOeqIiC9K
         CLWyH8VVg6qyUkk82A2+saGxP20MbuICg46XzfiKLJxpavwveon35ntuu/eJpLvixXf8
         9Z4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588380; x=1798193180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=qPV3J7tvzHUeCuGCRVSKp2F75IEtgz9aDaI0jWC5jmjOF2BzBrGBxQ/E28wjAv1TFB
         QgvRRLjyrn7xc0v8A0CSXYuXO54kKpBILLUA5uaUxf/hCsUFIctsx8M//wnO5JlV2Csq
         9KswpkPZSWsi04J/zLrdXbhiUfEK2ko8PC6Lu1iLhiufjWzlhV7tEzb0guLfsAUyngKD
         Gjxs9eYsADqxJ7rOvnUbEdcxJaTbt06Ez1uZHeLR0JsLfi8SJdcJxyvheDbSZOYt5KMJ
         bTllutFkdgmw+7SyX++eznyhP8I4m1YK8y/HXnnC4HHSEWwnHXflZhxrK8BirbUIOU9E
         K8Zw==
X-Forwarded-Encrypted: i=1; AL+hErErwvVD4f1Gyom2z2BWoYUZlUTuWqJxBv1NG4lPV73K/HRleISVRRstaHaMJUk776CPaymqIpO/uAiBA/57@vger.kernel.org
X-Gm-Message-State: AB4q+uFDYUpGfai2zKfvv+f1wqRRGX2lIQvIRSP6+4F7ST8h77pjM5Nb
	y45HcdGVNLeSEbJ1c/LVSebBLJRYYy6f9UspgmaDL1aFQxhTX/ezEP21+Z6p0mNOZyxxeosfsQy
	8rVVfEFt/FjgIn9UATAT3bj2XOjMu5AC7fyyyAZSus9GL/gTOKTfszEPoMOEmGLmL8XGs
X-Gm-Gg: AZFdTZesaUAaspC241M2U5miijzXDII6joLgQja3iKvwZfnG+F/9e27nPnpdgZmQmH4
	K7TxiLdmbvfqpPWLD3Hp2rV/D+qDCQe0iYpQRuSeTel3uUYRvoWjI4q3z2LBy0giZfpqZkN9Jp+
	jkyRzC4OdGIX79qTPNrU7ZyCRNEv3AY3+HaP3Z0liC+tbUtG+66fKanx2r2r9DYG845/XezoOsA
	R2UD80iP7ekiMynGxL7HtSERvbUi5NlFpjpOK2wSpO46L+FS0oNXEXtPOuSM4RW7o+CN5wVvHXD
	UZm8S06oB/r+idfk/4W20m9Og0Gg9YgXGyoL8+0qSIlc6Tlk9DMAdtCZn3+5oYMRbtnLmE+f+3y
	E+JMN0z3qKbYSi+N5XZX/Y17SG+wb3h2H+hHEfZ/zGRDSD7SvxfQj1vyhh3nE8Ud7rC+ABEDsNf
	xbDnkC+g==
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781557585a.5.1797588379780;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781553085a.5.1797588379266;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm251622666b.48.2026.12.18.02.06.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:18 -0800 (PST)
Message-ID: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:15 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mHnXmTGwGEkormKMZKjwmqPRUtQM-NaR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+deVX6Q63JLb
 J7R5+oa/CB6G4EB3k9Zyw7K15ORtVmlfWqMeWsoIzTdmy4Wj/n7uWNM4DsLrV+7iJpJgJ8z+DV6
 pFU0CtPOuXMTqqyCOwxhD3qcssFgAK4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/7loSyFigNFY
 TS39AT1v4aHSvKCs2vPVmxIW1P/poFCB5xkmxke0fAOtR8Cihhu+f01t8jI5eKCIn4B3t2TtI/d
 yxwDq+pUUOB2swVH3qNWwS18CBNzMSSLePuMIgoKkqWzwfVvylDqtp9UZnMV38tIDv2AriVWQaN
 BOZxlNBvo3qOmhx57H0NZO/V+z7BZe3bjL9xc8Y44hJj0+Ik+7UivPaZAlXD++MvDZ5oq5gI/ig
 vCSGaEd/urbDa8I6eSsQKu9Tajs9ypyq9yswNHkK4Q/v0yJ6zG8gXDvVYg/EbeQtMUT8WhRC6do
 u9y6veWrCmYAiHAnMZtTAHnOiyp2Lkccj0pRS/vUuYx48t3oLLBrW9U0aNKAeIEoXIsoXAgiMQ5
 EKmyrWsJ4naF9Dwd/53kwQr8ezLV8R2nvdOn88Endx8cP2V8Qgups3GjeHgrx3do8aZbfw96fWz
 J+ryvYvtJMVe5YthkNg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25059c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=V3JOME3gzvYMhgVGtCQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: mHnXmTGwGEkormKMZKjwmqPRUtQM-NaR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> index 2311c5fb44e4..d6c09e351d4a 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
>  			no-map;
>  		};
>  
> +		slpi_mem: slpi-region@98c00000 {
> +			reg = <0x0 0x98c00000 0x0 0x1400000>;

The reference memory map suggests base=0x9730_0000 size=20MiB

But since you say it's relocatable, can we just make it dynamically
allocated?

Konrad
