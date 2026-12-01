Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130154;
	b=OhdrFBfZq1CE5/p3q52LhP/cJrxpxCAJV3ByNLn3JQGJQ9m2JZjs0zaKcIksqzScO+bC
	 Y8KOGHI6v29mfBFiXfTXklZ/WIz/MxQc+Fue+njaC3F13Y49aniZdrN5drZlyHLn2W95k
	 prffWQGalp4lQt+YwVnAfJYh9mcmWw5Q3DBdVfsz441e/GBZXwuEdzj3kQOArzsfB4lQ+
	 vdqReJtICGdhtJ/nzqbV/vvRHqwTEfc0aJHr7y1g7sIcxpUew0POFrIv7FUutdtbiC4gM
	 slVfSLx4Xlqt3MaexlwpDdcydj3MVB4BLfNmXYBn5AyUz0yHLlCfW+hGHiia1MpWvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
	b=CJ3J6aheEn9oo9WLS9PV6mDBf36wGdRR34Pq4n5KUnoejnb46Qj3gdyRecrXsIKbbRBb
	 kB8T6jvprqu6qUGDDJzPzk0UnPfjSLu+MiviJPzstjuPA47oL3+DPOQK9zHnjUZAxGN0p
	 eHL+132IvYmx5FsAOZhntgPkmjElrE7XW09IMhJ1Uk7/m35E0nc+CkLGubRxEYYHjpuUO
	 EzIz2ExtzezhCgv0/rzC6Gw97uxQgkiXR0KfaUzRjW4Hn9uqsqim9TysqqwVBBD/9BijR
	 RsncEzFIzXGGywBJrlmDtbXQ9jV6ttO8IcVWl9wha5eE36CrtpYPaSi60bMM0jvt9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y9cJVPmD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D699606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D699606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y9cJVPmD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1aPn1172501
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:02:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=; b=Wv2bnSWOe0BIqBcY
	j3wR/cvKxiTrPVs+yRCHy/zHrpoBPhbubZN/Zvx5rRLtJPjCtjNPVOJIYcfONZvD
	EDVn3af+/jHCiSiqOg+VzziQHGrTa5lsNdr802O3Ln/YeZPEi5+DHq8UC3HSWywz
	QR6HPBkIO5aFgIkkMD5osSSSl+CWANBoam+DL1W3+r6lkKhBfXXeKhi0BF2kh4Py
	uxCpxPn8j8vOmgEPEV1ss8rTOqnhu7Hur7BXHshANv6Z3FBPr6xlH2u9lc1aw+lk
	c54eqOL2ngd5+JCNlX9JMs9pJaSdDb9Q1U2ZlNZ7iGwcmwsVPqZiWfw6kRVeq3gM
	V/LZeg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts249u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:02:32 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso613751e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130152; x=1796734952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=Y9cJVPmDcdySJoecEb6bZ1nQhOiPG7qGyFDLt0fJWp6SkIdjnyjus0oXJVNc6SME2f
         43kd28fG7/X8g9cDMNfTeadWCESI6eViDGuqQAMVOTOrymIPZK/ooEmgTUee1AEMKBNf
         EJbXOCMRCUO/sfBoIg+KDz8uyKubwbusFa+yNfyqCg02vqHxFsQeVixvunemfaAuR9S/
         wJ0VHFTkios7/XZLcJgqdAFybBDFt9Hb030VG6tmyX5TJaRnX6fBm1HZIY1RaXXbTzVm
         8XsAJoqk2xcPKh+TXaFGfQyiilE0S1AzCLKUqLa3/udVzwbFwQr2UzMIlcYS1PeqV7+Q
         ADug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130152; x=1796734952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=rEKdrPWyyuoeJ5FfjU332cxVG26hNwt2F5ZAPVzz+lotp3vdPuWpnFNlAGm1pVrr/8
         dZUjBQ3McAkD2WRiMUrPfwf8K0V41+yQ1FCRmkd0UxDQLQWWsqm6JOzbbkmWy3dLyd/R
         iPtlFp6ojHn4zGU+bKNLa08XJqVtrER5p2QUPbcoMg73Fm7+TSCqxSF5EXnz9JT2+Y/r
         /VgbR3y9kX3+jdTN3CmcMLOMVHS4gkmGFbsJuFYRTrxEQNSCdCtTKH+n+JUzCuYiEsUT
         eeH8HU7s77fggLR9q0MD+vim0gcCxSqpH3Bpr7h2ztZCJYJmKrv+yztNzepLlRYOnXhV
         bCYw==
X-Forwarded-Encrypted: i=1; AL+hErEG0SfOvHM1YExI2LhwXk4fdOTpLmGYdvMUdMLSeMjWj9HNAm7HkTfzy0I2H1UMwKeS/npe3lTQqbEMovx/@vger.kernel.org
X-Gm-Message-State: APuU4Z+wFiNEXKYExVDSQnUNk94eGqFgkOHZOoKwPfNQ1495Ulld8y+1
	04niwOkwVu0UVs8Nn7OnrT78gRi/wGj0/C/uOSM17whgRZZ8mgHvoExmbEK0MWizYAO1MdBj6Er
	ZPTIF/x/IbVcwd0tKIWIzfpqJLsHPwW766c4+ham/Nr6PWxoVR2bCGs3jn1RcCxhb3aGF
X-Gm-Gg: AZFdTZfeY3ImHMKkcOn7unfcxgjQjhDBFqgTqjOiGxCMnwTtGBKuBFrjJMGfhI0CmN0
	34ediSVECiEUuQ5IhPAS/ZlkWxZjeg6g6+sLnNEjkLa3AcXqW2gx8tB+6u20++H0Y9pzQvrZjeh
	7ybAEDmh/RKMgZZe7cfoLBGSHsGTmqVvtuZHsLt+7yFZDoLVlIlVw2IsSnUH2jFyYt2ajvrqbbc
	5/gINUsK+uGDJ6DJZTKvXXJjxHjlkaLoUBGGhkx1wTJ9a3WBTNxZKkHzQyLjwRAqfq8v5QYbze/
	0nNzeVUuVnNZHqVgO3D777VKjHyhAIz2O4PeF+av6ATJeKydqIlJ+nE/ZMhdgeSi0/9d62wRV/7
	xqcKH4HgJaiUGCHozx02EK+JF9n403pKLOgvOf1BrH1BW/9yEK+1Mi6Mr372lrACKw/FuqQ==
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25032056e0c.5.1796130151318;
        Tue, 01 Dec 2026 05:02:31 -0800 (PST)
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25031965e0c.5.1796130150660;
        Tue, 01 Dec 2026 05:02:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1240263166b.10.2026.12.01.05.02.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:02:29 -0800 (PST)
Message-ID: <b03f2c03-821e-428c-9ea7-8556c62dc9e5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:02:27 +0100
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
Subject: Re: [PATCH 1/3] dt-bindings: pci: qcom,pcie-sm8550: document
 vdda-supply
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, mani@kernel.org,
        lpieralisi@kernel.org, kwilczynski@kernel.org
Cc: robh@kernel.org, bhelgaas@google.com, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXyen0RcOnyPX0
 YflGIvZCzKTEDO+C+XZHwRbWt4c2kDumi5L1U/9ebM3kXuMAPf1RiUWHM6LiN0kTtmSt4sJ+XcR
 /AhM8vId/x60Xf5mR67NUzAd+fyrPloVrqAxcACPfixX5njRjCnHPBuU0JFwestmHOwN30sdQHx
 TjI11l3+U0+wtPJsX+9ZWsFv2FrqPnPMG2sVG/dgR3qhL9gO8MteF7zmU0y+7pztC8LyRrlBUZn
 dCA6J6w1J2zKbECgyobZlNTmwta95jJKOn+MOKJxjIt94xykQ9tyoJpeD3ts19KQxB6lqwjLDEN
 rcH2KmLtAafPvGoXsTkUqk9Rb7k0pvVG8ydf1draqhjAjZCBMQQC9+//zs8vg6N7oY28aCyPPFz
 WX6yN0XZ1PCDU0zE9UvlLfR+IF7NWZMhsL6Wn2LRKp4kTkMmFa1/bM2iDNvxbwtkgEJEUQM/KFD
 ioD8jrFcl/HDN9AY0Ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX1A/CqzxDnyf2
 e0Jvy146iP1305OIIOsdSjVdRFngnGLyb8uRJHvp82ahhfHItgsOXkbWakPSJGXwQFxFj8M3imT
 2YvxXEV/7zwB5v8vlR+l9ndMHOp3hw8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec568 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=-Sp7MDgEXv1GCGuKFJoA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: iwSWNuwuYrAArqsyEiau0QgRgi4snI_U
X-Proofpoint-GUID: iwSWNuwuYrAArqsyEiau0QgRgi4snI_U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 12/1/26 1:03 PM, Qianhui Xu wrote:
> The PCIe driver (drivers/pci/controller/dwc/pcie-qcom.c) requests the
> "vdda" regulator for every platform it probes, and the older Qualcomm
> PCIe bindings (qcom,pcie-apq8064.yaml, qcom,pcie-msm8996.yaml) already
> document vdda-supply.  The SM8550 binding never gained the property, so
> a DT node that legitimately wires vdda-supply fails dtbs_check with
> "Unevaluated properties are not allowed ('vdda-supply' was unexpected)".
> 
> Document the property so the binding matches what the driver consumes.
> No DT or driver change; purely a binding-completeness fix.
> 
> Found while auditing a board that enables qcom,pcie-sm8750 (which
> inherits this binding).
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> index fb706b139..3e40f1cf9 100644
> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> @@ -62,6 +62,9 @@ properties:
>      minItems: 8
>      maxItems: 9
>  
> +  vdda-supply:
> +    description: Core analog power supply

Sorry, this is slop. If you want this to be ultra-correct, you can
restrict the requested regulator lists per platform in the driver,
but that brings no practical benefit

Konrad
