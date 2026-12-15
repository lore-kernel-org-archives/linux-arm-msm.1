Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333285;
	b=G24Ohf8jrz1W5IHx96nF0Q2eAHJvvLQyt27GUe3mSne0fWsBG8PdDmG4/CIG36088uCr
	 F0wpyFWmH5dBWeCkdlG+3sEg42vfJ08sVoHetjXIgQuEAW9SKIZQtgMA7+7YLWars0MEI
	 np6vyl0scYeOHiMm7dg9gJ9c+Gq1arL3Yf9HL9c/6Fn+WoarUdGZgicLF0ygNkj/XCFDT
	 FFkQmSVxkXZ9o+uWVBll8ZmfGNE/mQLMuEMNBPLrb8Sfh+zeR57P6RkEDFZWFtcX4q5+t
	 u7D5uldTNbQZTube8oX0v+GJk+6Z3tHFVZq7PErysgoZVT6Seg3lyPhx/i8Sa95rLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=;
	b=DrmFennzwnX7LvVDyozZoX6bfRbWGzrevYgLy1RgqE+LmVfv7Mf2fPHMj5OjgIxfe7qv
	 D3Yjj6OX4T7Bzpo//cWn29W2Sr6jdlZQsbYCKdIgQeSHvIW4g2n7MKL3Lj40P5Tjcik+b
	 dQmksuwrXiZs9HkmrOvynSQilo99f8lfPGt+BpFg1FKI0sGbPjSeH3dcwGFQwLTuxB9gI
	 YOffH2KQ6uiVnTj+IUmjHU8TvLukp7IvKlzSLZ9DFV9oY4mVTESthVEsHxMko/fHwDY0A
	 ErUscr1SYx/m9g/7/Ug0NaGuZS3JOoswJp6NcgsUwUvYcSRudHsz6zQRNjLDgGIDWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLpTMYKD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLS8R0az;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B3F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLpTMYKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLS8R0az
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2qO2433937
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=; b=DLpTMYKD2gBxK/OT
	5ewLA+82joY4qpi46bQgg52Mekt9hvbTJa10tvbGmWQhh1UXH6J+F+nQaf85rM4e
	3c/3MJ6Np+j8+SW8KfGL2XgPkPm/m9wjJhXfgmaxcob/8fGJy+8WH1oPHFVgdc8o
	ZnZBICt/LfxIzrv4J3Gw+6QE/lmrehe3LTam+iOjOI+Np/IaX5/se+rWHOxCBOId
	bxQbXPDqX0H2s/3mX1xJcPWQAw7bmilGZmLTgnqZEAZ7F192twwsEPLl04Ds8t6T
	Q/McWeI3OYLsB9p+Vu2oeJMlzplCiFXXVVNiFmrRT14it65tG2UjQk1yEh099YKJ
	Uh0+9Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e115t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:14:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eafd730b4so862301cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333283; x=1797938083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=;
        b=OLS8R0azHs099ndginvvACEqqhrP+mA0xW+Lnuol0t9SgNczUqKyhaBblK+Xc5Vols
         guY26amGFneWlPoU5Q8+C/0va36LD94TMtnzQbEA2DLhKbpamGLIg3YSe+pKRuVGSfOd
         GM9Iycc473gd7Q6skA5XkUqZf93UTJocCAeST+ZwBb8HjF8oDJREtLPsEH11dXaWAPQH
         6lQdSwTIKmBZ0580dWVaip+zYZsOtqriJ9g342BE8V7/tma7MnhVaeWqCjPzIR2Ks7/T
         kPGWymkjetG5L83L37UZ+gp0//v88XanjSD9yT/am+ULCEy+Yjl9l3IStftaulHqq1uW
         WVaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333283; x=1797938083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=;
        b=Lj9WKWqrZ/nRN+o8Yx5uj2OBZVjE3OCVriRZUVNg+mtPNVd7JP//J6ceV0gHU+HsA0
         YWU20rmyqxj70DLSB6eqrKyJZHrL3sQ+C5sSHnCsTV9rCNnc+Ey902QzXCoF4vXk1yH1
         YCXKAYZPocqTHQsKkBLpAMWN9dOwq70PPNT4a4TvPly6uqmMTMBIrKhS6xSdPJ25Wojs
         iFPnifakJfGn4cX+kdpQmzRMdGAR+m6svIPXJk3pBXvX24v7mhTBD/WYEcQH1vUsqXRw
         LjK3TCOSp2jghYDQiKPvI4drNcux7Q+HLyo+i+yVksFbjX/kC4tZt4y+WRavzXbvGjb2
         k9qg==
X-Gm-Message-State: AB4q+uHNlTp/jrEMkkZNkC4qEI/hpLGLpVxFJbHGjis1TNHxCHNkO4RD
	YX6dMy8nEO6awZ74oGsjIhf0qy2pX7yNsv+lwN6j+dABBj2T9k7j/MQ4nQeAfR4S6iPRu1TLfnI
	N55LaDn1hRlzJPk+Rp+9SaFZcAXQpjcGU+vf5chiX/amYH1Osd2SjAlar8JGoO3uKhpUIosa8u8
	zu
X-Gm-Gg: AZFdTZcI0c+W5U3EcaW5oU102RPFOWdoLzicZkmvi0zYUeWyZtJ1cFu1sbZDwEEQg7k
	N5swrV8dagQfb4wlfUFAu6xX/F/+Io20s/KlrHvbi0IZeoHIKlszOaNvm8NnyhpnXTD8jhsOuR0
	ZmLwjqCnrKlpmbn3NmApt6xo5c2Ehs+BJUAfy0USsJfkqdsTqieqUz02GyUvnij37qMRn/8u25E
	e59fHyzfSw7ZW4jSgsnlZsncZ3d4Bk27vrv2/rexpx8aBOfWXrzNncOEffSNE5xDeTQpoo0TwJZ
	KRXB9qM3izPsnQXetHuplHu+9+9FnkYcb5M+OEcNuhBai6VKJlTkDPnjG5W7S8MVrE7ZZbErmnL
	tVDAvr0vb+/P3NEGUbLgPZm4fqKMohGBRs7TAZjiYgL8oIHEVHcbgNsUBLPPedWrdUaL5rS8=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr32120941cf.4.1797333282761;
        Tue, 15 Dec 2026 03:14:42 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr32120401cf.4.1797333282099;
        Tue, 15 Dec 2026 03:14:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578931b5sm45722766b.58.2026.12.15.03.14.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:14:41 -0800 (PST)
Message-ID: <dac3908b-18b3-45c5-9736-de9092f9f308@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:14:39 +0100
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
Subject: Re: [PATCH v2 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
 <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX6kNbhmy58Ksv
 quIdSULjzpf7IrxPjcMbYCKf16WPIyGb0tRLQEqHkSCs/hF3tzdgJqEG503z8COeoTA1I7kO4cA
 DHoTkfI3hnI9pL6b/hkorKnLMuRHIw0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212123 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Rq7bUKYEei89WYC7L_QA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: fEpR3FysG4yD7XenAFVSlSYEUD2PZ1kN
X-Proofpoint-GUID: fEpR3FysG4yD7XenAFVSlSYEUD2PZ1kN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX0UQyqIs69i1h
 4nG2fMHb9gjlK1txSvzjzTHGFEB0inWcRC3od6kPNPItwVcCzBP0jMg9eUrPMqskJ2rq3JFUcqN
 p/vbT0K0G8cMV5KmBCHXsA/+x/MOE4MZzAUf8J4Wp4rcSGROwxF8RzSeTyRIJsxwFIbUtWD3haq
 ArNfH39ezcnaTWmpaY7kFHNjJLaCpLcqc07rkLk4UINaLBPcO1QK74CVn2hs1q9RqhkV8blmEUU
 o4S886FMSA1dXjrAGlCgf1pKWuK8aiRYT28dy+APk4AqLCkX9fu7ur/dYTMjuOj14VU45QSi09m
 u7fgvnGHQvGaWMiDPAQi4zlNZG3/reZM1hKIf0mDinkcxzvPm/uR8zFNPB9feWc0qEBV1guerPw
 lOmpvoaV82JK7DqOxzW/Hx8lpSl+L7Ffig1HqoMLWNbM3ltKK9Wa1KUJ4G59qXz25xO/iHZzJNS
 /iiMJkPZgsOs161nYKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/12/26 6:25 AM, Anandu Krishnan E wrote:
> ADSP running a compute-capable firmware image needs an additional
> unsigned PD device node, same as CDSP/GDSP, instead of only the
> signed node it gets today. The probe-time capability query now
> caches the DSP's attributes before device nodes are registered, so
> fastrpc_register_devices() can check DSP_IMAGE_CONFIG_ATTR_IDX and
> fall through to the CDSP/GDSP unsigned+signed registration path when
> the queried ADSP reports FASTRPC_DSP_COMPUTE_LITE.
> 
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 2c662d463..db4da8d95 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -90,6 +90,14 @@
>  #define FASTRPC_MAX_DSP_ATTRIBUTES (256)
>  #define FASTRPC_MAX_DSP_ATTRIBUTES_LEN (sizeof(u32) * FASTRPC_MAX_DSP_ATTRIBUTES)
>  
> +/* remote_dsp_attributes[] index reporting the DSP's image configuration */
> +#define DSP_IMAGE_CONFIG_ATTR_IDX (14)

Since you added cap discovery, can we perhaps add all of them, and
expose them via say debugfs in a separate commit?

Konrad
