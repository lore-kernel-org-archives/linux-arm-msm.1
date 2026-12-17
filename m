Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498966;
	b=3IK7W37tUl9xvs1omxUsGK4p3ArA6L6JH8z6DACKx6Rfar+uqwTdJzw8XmuWIPFmUEnL
	 2kf2JzMAEqaOHsbs15riJK2rbALf1+o4ddzPYeHQYPhl0nye6v8Emi/XWpRIe9N1Mxtni
	 AWm7GTVDymGb9kS8iz7NE3+tI+2B9o3ytYP0xLZ+VvF+LBE09DtGmAs+zoo12UrbwS32Y
	 lOuDmri3VdgOQ1LH+1muF2kLxoUuxRVaV8szRiMYTbcC/nIriOpfE14isbN2w/tQzj8dO
	 hD+pwwkay8PYEnjHNXbqnsy0VXl3uBY3zQr2oFwW2XrqGOqNt/F+PHyXS9eGRJbsqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
	b=WUgNPpDvJN+Ly2JVSX/o4cwuYPCQO2vXwxxeF4doHRoGeRUMnjmQ4Mqjwb+vfhEHWU1W
	 BkG3QABG+NerIh1NUysVns9T5tIdypMQA9P1K2LwCCIB774EbR8lW8YwYXhrBINh/r/48
	 MkZqoQ0pob/pjwg9x//Tjah5IQ8DakVdmpUPyzii32oZ4zjWklp/SiFJF2WfuIkwgyrSg
	 wLB485lFkx20ze7bMXo/OfgCE+cbR6fkrvTDD+/LI0oAKqtyWfvsv3Zpimzl7ZZV4ubS4
	 qIxMUpfRdOgScT0yzmhxoGfYKwcYLcvEVZsbD9INKUsmHQ9xBk+E7DGHgpLmlnxm4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CE8606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blnj4127322
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=; b=Xnn+ASKV+fF7AccL
	t7ybd5yAiJlpGnGqirMldRNh+JUElBSjhbMz2vQq8Wuz7pfy/cRkeIVplU2SKDd9
	fPw61Rklm7/I4qgfJAk3ceEhVDTw9X+aP9Rt3dNFMzYZf8I5546fyY0LwfDJpCtX
	Fv2nhT5P9R55ulE6dosRM9+UbwXZoOgrpJfikGGNsueRfRrriXtpb1bD48lARFu9
	FdohJFuIzeBnZ6wxCvIJE+wfcDhtu4ItngO7i+KgoLZOymskSW443lRiiYq9YBb6
	++lVF9gsEsTKIjJ1i7fmOLK7aSEkAAds15Bv7vIek7EHzgu2A9cI2X+9iHW+F8X3
	pR2qsg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rda3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:16:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e8dbc494bso14568385a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498964; x=1798103764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=K2dTXqhlYAQ2BWv3WjtKZAsdqVD/6Kmz0+gkSBD81zFnHcOIOUqrGnZzwVehkb64zT
         ZcPecdiWLcgONyGbbIWpuH7XZlDFkZ33afMfQH9PP6JGv0ezZaDnb5IImkp4OuOTtDnb
         0mPii+x3TiLN+DvJxfXW2y1eQPjRHAc3H1AfaMTX7GRipeplW/oFvjo57I+tGTScIfdy
         Ew08jePXtJcIz2BIHTKzJUU5AcOuw8cb1rBmR2TrLgfMRzm/JevTYADU/peKWhD+88gn
         5825WL7lQz8lKoJvhEAyt4iW4OsQcXmytaHGxNAGhyEH26bjC1o8Aw/HfclfN0P4Z4Fp
         YkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498964; x=1798103764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=gXqwTRdxsY0ZCfpqIPgp+zyvH0Yz4LfgIQP2eg7Ti3biX2wJFyOpIY+gxRVUF3Mcdh
         0E6MvXSbGCdKb2hKcob61R+OnqwOuDw2rHd41n21KM1VBKUFY+jltmAx3sTqj7nF9c+Q
         iHiDsovjvoSNZ3y0t4pmd/SRWWAx8Mc4S3VQCErDKK7sEX39tB7FK3I0oUp9mx+InGjA
         z8m/AJFgz9WbSDnvCdW+WH2qgP9T3/hRIvOwAgy/10vu7QzgfUA2Mo+BbcsCyuS/y/pO
         4x8d2XTvc//529Tgr6liQgt2d6XBOaMHh3XGSCrnmS61xDsaQDUWPltuVE47LnbfrKvc
         /RaQ==
X-Gm-Message-State: AB4q+uEmsxwjiBIDjzR4KAP8pMB8LRLx1LaK1mMw/mnGcFhegmX+A3pr
	2Z/qzO/2HdXd3140y17YLFIHiI2e+W2OgGgolMmYZf5KKDUEb0YLVEVl4s9Z38RFrD5Ysor7/VD
	Wm4dTZme/LR3k1r368wau4buvFji76DEPVQ81hrQgd0j29b8dJXkthdLC2IJDi0wLt3sy
X-Gm-Gg: AZFdTZcitETUc1wveXH7XXCvWxMwkt24tM65A9564xFXjGblf5SbR8BcAAiWWl6PvhB
	GiNrNfh9bDl0Gn/m7iJ4lTTddYJbhfFSZI1I26o2bOodc7UbRyCHCK/iYPqeYUk7SDIOfVq5EvR
	NNb9N4uT7pn13wCmjSISINmBU3zC8UWmQ8pLhwTUWuANrPRWuOQ5hkwGF9ZeMvLzxStcG4LXdjb
	OM7m05ER9AJNiWPJbH02mA8ZdCfMFtDkEFlXLpCGM7HiNvG3hQkASpdn4bTgzonZ4Qd2qx6Lg8x
	ha/Z4JazRUSyX3Nq2appknGENDedVMozPaKKSrwh2h8RTdEGaa3KwxsNQ/3M7qxDpcXffCtxzby
	VzlrEhSJ/xjZuah+hKaMAD4CCb2Xd2tDUYFz0Nm5Y/YNuFzbBbLcgFqCjpUxf8aH2NoeHmv4BZ/
	dWJZ1jhA==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204677485a.0.1797498963817;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204672685a.0.1797498963336;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm158138866b.42.2026.12.17.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <315cf618-b544-4cfa-96e1-9426141514be@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:15:58 +0100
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
Subject: Re: [PATCH v5 2/5] drm/msm/a6xx: Read the PDC resource addresses from
 cmd-db
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1QJA7gspe5SfK8ag5aBujCZVglaJQrHr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX8cc6zsDkiYiK
 oreezQusGQAGC5nAPeCJX3coaf/tvAe6TtMIhP7pZAbW5b+96EFLU540awjbo/CRbp5CRvLpqRb
 kFkUDjvvU5urcooo6ey2hZR+zX5enww=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23a854 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VU_ZnAhXrbLeQt2rDNYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX+xpX3uA7C22b
 yNn+e4az5dFENRBrmn8Jp6ZQEDBdG3YzESnqes3J4RMPyjRE4dFHYr+Xv5PIqjSA68ijSoiPKWt
 gWotvk/hYm3wt8DAN1PTSJPa8ln2DNyVn4rJr+d7A6BV4qlKU+8hYJ5hgdTD2kGdWXt+05IB4Hn
 G3xjiQX6Cqv/MwvrIeu18aljk8oEy8Ye0Gujtm9M0KkcxH+HTw1NPrw+QYx+s1U+QvZJ8F8UU4j
 oTzhs0EsBJbFjUDK3OPqiynKE/GEHzddGmzW2aLKNsBFozxUsuuw0SgAi24LUpBrk/163yqxtTp
 MmdnFdBiEX78oG8FG+WiSbmE/nOkIDvG7TntCtANMRIw9B/ikHp5SsWBZdatbPU2z7XVGSsqUhy
 q4kE836fHgd1VSch/VqbKV0e2XTfDzcVA0PyTtfboyaKqfWAKV3jZvcn4iVn9dDlTBYxvZTxhtD
 hB12/97xwadUwyNC+PA==
X-Proofpoint-GUID: 1QJA7gspe5SfK8ag5aBujCZVglaJQrHr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170036

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The GMU PDC sequence is programmed with the RPMh addresses of the xo, mx
> and cx resources, which are hardcoded per platform. Read them from
> cmd-db by name instead, as the downstream kgsl driver does. The PDC is
> not programmed (an error is printed) if cmd-db lacks any of them, and
> the GMU bind is deferred until cmd-db is ready.
> 
> No functional change is intended: cmd-db holds the same addresses as
> the hardcoded values.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # SC8280XP CRD
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
