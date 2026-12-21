Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851737;
	b=eebESI5TpN+6VMe9pa4Gmg+D+htiCtWTHw1ygpDA+Vr3a1puDs2DKybl2dSvFiA4zcxW
	 5QsfXsbN+OqtPXBo9yErvaW3GlyDWwYxDQK/UJNmLCunNzF8+aN3Vir2zACV02RD+e8Fx
	 NmxuN5WqgA2o9uJNFMcPcBddVS6rBc/Hu6Ue2lxIIjzfzJVaXzSeLII9Eb7Zi1z4jEVvu
	 phoMuokbASPAbo7/+NofX8aejzd0Ho+Bz5P/U2IhXYe0hEwf0Oo/ZoKq6lWlfdkXp82KW
	 lzpbg+fL+y+AtwWHF+DtVEHQ0UwarqTgp1UE4c7M/4V08lD/SVPPf9LJ3n46VCF2MoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
	b=E3UGxom11jg5S6LsR3j8ORgi10BELPPmmxYXr+2MGyjQ7sLSkluOSsPFnoMpHDCZxI6j
	 2nYo6MBOx3w0US+BFAwDVfU63KExWISineGLFKGicYDJbs7/P6ArS1gWzzJXHGZcVda5z
	 t6YdPCQBfeFIU/BEWp13Hu3AP5dixTMFp1TWo3vDMRV9JnS1zG7JAO/MkbUVop2aM8Q9L
	 3zznVG4UrB9avHlUje9kP+ma+DCP7HZ40DAQ976HYVLfKW4Aab2wByashPuo0o3qE09hE
	 py5nIKfbwPmspAQTMsu3oFifVjru8o7N2gvDK62Lt3n36licKgqpD99KcMd/nRvi7Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1D5606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nw5X3837525
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=; b=AYnL15nmTCq+KeNK
	4aIGqnwcf2heTm9FZ4Y9PV2oITHzSo3bWA/lRKUQxQyHQ01VehL96afWgbjXhzpe
	ouUwYfI09E8sAadJAclFKT7n25sjjb2EHLsKW5NzM7cL051ntUlvk7MFcAhKGARa
	AOShHCdUX+tMtgrv5XBYmivUSLpSFOZckOOFB/jY5aiYeR2geP4vuZIj9/o0dmCk
	nHiCEXn9SJxRcYPuPEWNw1PKtcXlhshGzwRuqSfonyYbLNwDqGj0m5sEbfzcKgwU
	fH3TsowHH3TGzYGBd33wyUSordxToBMdcgNzujEusI5HII249TxlBX8gejzyTq+i
	5hDTlQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s35t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ca150e6f0so98463785a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851735; x=1798456535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=a++Hkod3eUX5bNlQ44zIz+mbL61ffXs0b9tupHug8oDL7m898CMDFOl14mfhBJdlwb
         In0r+Ck8SvcakcCH5E/HnR3BIGfVXPlWa1EOt/gGOjSePOjMBMezEdjDV5PfDM/ngOTy
         StnVBOtK4UYV8+9INZlSRBoyhdSqOUjqJwaPBEDMUA9isVLeoyElIpgCBLNgUqLGkuID
         fsuc/ftASIhdjjcPT1zO/SjIVgamg78a73oo9DmOhpua4Jb7gJnogy7w0coTdG1quw8e
         0ACfgfhVczqVeOod9lgwZ1X2DuZs3JfH95oKR4U/+5u3XRwSWcz2aNl1KmWNV/m1mAnU
         uejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851735; x=1798456535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=j+V9Z4u9pMXzymkKPDUEaWzcdtsNev6SGYlq4u5tkOOuVEtRVAljjZ6lcbH0+UpLGw
         yRbJAj3NqN7m/qsAwzmytwMBnDyaItoP74afBNIQ7h1/AS2u1+ovwOFDomNqm/f7fpAN
         O1XKRR/iIX3sJDZEadDms28ZdE8uVoycARIss3mYVxhHsZjppHyF0sFKNnelE2/wJhBm
         W2FdhSq7BvPn42vqyZ+jGSGnLUd3Kvu6nWPauIPHbOMfIkHa7XeNvi+lHHfRAZ+JjdY4
         CsFtQDzEHEIS8nueWd0JdlbV48MP/hYJ/JnE5j+2BXRmxq1vIFJXVmCczpyhV2yA0IQl
         NpUg==
X-Forwarded-Encrypted: i=1; AL+hErHnQYI86y+HYhQ6oJfxGnG7UttXKH8g2I5YGNKkX+0pVLaUe08IqkGUone1OPe1vGT6K94uoz3cv0nZF2lZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXnZilyXtppjp8uiX/AIWzeygfTzQ8kycuDtgJLjSdELwVaj6
	7IbwEi6fWN1GvU//X98r2cqZ5KQqzJhj0BgejglPRkJZNZCSvV/E66Syn6WGMCQLGDtmix/8Qe8
	qJG/X+X0adbLswc1zN+Ieg7kAe4xCNFIdnIEsOAlYZmIejoXnHlQ+g7VGAoa2AcUjwUUq
X-Gm-Gg: AZFdTZd4gjLeHTAi+g1suXYc0vZsTsyeJ0IjjfUKFRx8vqKRdW3FITz5avONRp8nmhd
	k23yVOA/3NQ8IJNPYqVdZKze/Rq5Akd9BttYx0nr9hM6R+D6skcYyyFRx0QsrWXD64hruQfiikS
	kZ+GlphPhAMP4KBCrzuVhgOjXBOI/VJX0DVcaFwhxdjYfNmStsXcm5aL7hRWLxIqvaUPSC1yUmL
	tJ1exPaBcbIbEFcOgGPNscSg09wP1GwYAMjdTjeHp8m1qUgNhm3uHep5kedSzwtdIovhfG3UnEx
	896j8WA/EB0cpe2aO2x7mrybD3NOjSj9n42pC8qKOSYaSflfrEM8aSZ9jk20PgFOI8PBMiwn+nk
	XIKOE7h8UY+iC332mIgJuYkTHa2v9BzZDoOknm66xiz2YXtNog8zm8mm0P0z6PohYAKEK6Eqls8
	GOT7yDAw==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221781cf.0.1797851735358;
        Mon, 21 Dec 2026 03:15:35 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221121cf.0.1797851734710;
        Mon, 21 Dec 2026 03:15:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm164616066b.81.2026.12.21.03.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:15:33 -0800 (PST)
Message-ID: <59a1e74b-9bc1-4b85-8018-05044fce847c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated
 reserved-memory nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sashiko AI review <sashiko-bot@kernel.org>
References: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/N078EoZQffp
 6EDKmd5uuWYxNVQ1sP8f/aQUlpVswDOIHW2cw361ncW22jhqxsGYuXrENTrtMkYjgxMn+dQh51g
 rOKfAXDUik7nuEfGJKaL6N7vEaesSnA=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b290a58 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bq7s6sOGaah1R2P-7FkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: XgqRTMABj8eoXcgxW7Kygo3B3f245Gck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX9CxYWM+hjUnK
 szB6rN+8oFo+lXmFgTn77H55yPZFZOKIJHA5d7LoYhz30ZydX7zt+7UPa0pHX485TnAJvZqBt2c
 XFM78Vil3NHPS+wA+kqxdIZSqJ4/ggtXVbCIOuU0U4d8/xmvRxFmuzpzX0sWM24hiHdJKdl0H/F
 glRMox0JYaP7Z0HmMSULGva4tMOordiQII28MJ0in6JfkxNbFSaAazjRd9eLB/l5g+xvJjj8tL3
 S+UUExbfzmuM//fHH7E1xvAltHPZknEV13FIJDKB2k1yPCgMLHrp05rfGa5XoreohLV+8G1ScBY
 LzV7GZs/OMw0TVlLsN9Z2+CaRQ05MfeY0UKGNIBT4p9u0tcsWI/RIs7RaSABRP8Nx/0z0MWzkWI
 29JfrY5tY/7kXpWTDj/r2Ud3q5upqQfFmMJKUqSEKQcw4cGkfJumb5IFcym1dpkLgtnTJEOONrV
 jZsIJoPnRU27/CS1b9g==
X-Proofpoint-GUID: XgqRTMABj8eoXcgxW7Kygo3B3f245Gck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 9:29 AM, Shawn Guo wrote:
> lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
> label, but redefines nine child nodes with exactly the same definitions.
> Drop the duplications.
> 
> No change to the resulting DTB.
> 
> Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
> Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
