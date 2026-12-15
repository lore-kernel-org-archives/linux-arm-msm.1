Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347408;
	b=KigDBR9Q3thgwf6O5rNGSGenymbDEO1qwH/5tXcOOz8s9e0173h0iMHjmesWgueGiQt5
	 tuX6avtS+FZ0/zJ+u9QQ77SzJGtP9CzoGOwIZwLHrf/vUCTSX5Fjn9k3genn0cfTTswRD
	 w3BsqAlyi5dc7mv44cABpTbcS+PDDstCJmxytZuwkwz8M5WuUWPOr1185hWaH33zi8hqK
	 OYJ0VWC5MY7XSSUJ/lqF8gckfnOZz7IrW82LEGqQQEbBB2trAxTUaKgL+VkiSbLYNS8Pk
	 xoqH9Gj0sYOK/yy/XdHDaxrULrUWU935Nci6Z6jiqadR/1HaSYqGr1d+Hf1wlYnd3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
	b=K9jG8DpRXHiJAio59OeI77XLBHIm5ZIrjdSfDFCMyfKvuSjihWSOEMCG6A8taKslT4k6
	 P3g1v9dwjS/GB/3DNkE8rvUE5YZHgazVAc9jJVpo2dZs8jqD/6gYSlIjZ1Y5nl0MKqU1v
	 Pr1sdAZk/hZvnOSY0Xi7A6cCRVUyDD2my/6bZSQfNCV1YgIg+6nyVHHf/kbzfhGx4X7Cw
	 Gh9Gkz1J732g5GrgDnPeOw+qgUIoBDtrtW7j9dX0hIrFV+RlB8SHPa7k26aHbgNxedWo3
	 aKq1Tkv9tu9K5vA1wdxHFnGN3rZWfs3KcKfuX3Q+3wkPnUPW7cSPAT5yyl6dAD90yRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02565606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02565606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25RD2573072
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=; b=BvYkl02wFA8PJX5v
	3nUJB3UEhxQRlmUgHPMAeY29FdrFqjldDzmrCLJVNrwHc96rP8Yyy+zCslcMI+Fg
	Gg32Ap55Nw+YJbbC9jWc4a7dPgSGeZZIX8iNyNrv5bj0BH8rfyxxDxZ+2udRtJBY
	UIzoeCaP2HlwEsxDTUn3tyXsBO1jHIRAslAcKvnBtdkeaB3+FrCBakcKvaP4EMx/
	MXtdYNAILXYB+Zs0eYXI2Pwr5+nIME7O5BC6q0B0ZZ1fKqU6iR/PgE271rPXnsU9
	nYgF2r1LXtDICpTxF3aAMb3cnoMhEA2xBTBABxBQ+NRrLYlEg3ooKEWBxdx6uxfh
	PL+7uw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42jp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ac732da3eso89646eaf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347406; x=1797952206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=fqOMJkEcqRA2twVNKh5pj8cQWjPyCeIojYF+4QyWBU4XSFJi3Xv8MFIYavkDys/2V7
         ZHZaIlQeHoJz1O7PZn6OW4/AVW6vWXzFXRXJpSNlx6f0pJNxnm6hR4OffNszpQZ7T+MP
         XL1rzXlDNF+1DMt9118RqigAoAulWXTbhscadY+qIo2uhN0vwM6k+Uk7FA9fn+ptP+wF
         lx9M0JPk63T4OK0wstLJbEMxZ0qtpd8rNVpyAT6TermtNvIfEbkNZA9iTnFihHKpMGd4
         ybxKOOignUizVSphPQDeGoLmoa+w5Gb/jOyCZU2QpkIbt89hCRMdpPcI8Km01QRsYkDV
         KrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347406; x=1797952206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=z72mIFJp9s7GkBdoTpq9WwiBQbkmEr72DB3euiDD9g7CqUD5ZFUTJ8W0gvK00hFhcB
         OdhLBn0ZicVO60os+AKWHwNlyrNlji0cNzEVu8+u6RwijNrEv0lu+XdmAun4FU5PFo/6
         0TYHDS1BpyA7R8F7So3ZlzpY8lMskRdRWm5aWk+0FGjnJIMKUCbOsflqCNvwfHWc+zN9
         Ivi78+gsFZQjmJB4fZzLBSIvb86S4na5WGpX8Kbh3Wk0h4OAMs1yimqGhwE+/AXmwdiA
         Ybv596jEfhEi1/CK8W7lXuZ0brZI1NzrpIw5TFPwJX1QuuBETKiveLN7kXafVqy+WNH+
         W1gQ==
X-Gm-Message-State: AB4q+uETxv6G0Apo721lw0VnBQXNYq1F/qf1E8b5csO3sLxGdUAFwppK
	veC6v06H8dgfscMkR/b6+lEsVRyA7jjVEkPxWWm4u8DTi+x1nctWBvNgsXdMUwtHaKndm0M20HE
	iGh+pMVV/ohwatFh70L42W/yy+U3IikSfUtdW6GtbKCFxKnXZb6bmSyCZ4WuYR4LDFlKy
X-Gm-Gg: AZFdTZed1G8gOruGAUiuvvcJ5OaEyNQj2nHkWxHygbuBeFDd3MmUEfr/+/+s1YqBbzT
	Y0lsCpqwFZUOtOH5+Ldz4f5360N4xvIyi2apYvOeCMOsc3TfZwK1+k67qI06AAQCpSxqlAPG+dI
	ZIr+oAs+JglP6oNJFJR4WnNBt2vD9SbIwxlRgGQOV7Gp/xyuQTqKZ+cwYhLPIBa8Nrd9U1lo9i8
	xyH/8QBtVNpi6TL13qOyRrFqBmgkq9L2cebwpzI1hcjpTOLbkiizcIrQ1/b8nrAm2u3kgSWm1IB
	9+LSUQTbhaJtUoNk/nYfJUKal/HrwTa0KgSTPQJ/4j2Tjq8ucSy4IZJtlkI9ricG7Vfd+xg+tOZ
	nVM6rtxIJX5BI8zpwo6LH+WOTT0dn02QkjuyCsV5jPzbnn7rd17u9iJ4DacsKQKAJRhLmNL8=
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1087052eaf.2.1797347406509;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1086981eaf.2.1797347406048;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm71293266b.60.2026.12.15.07.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:10:05 -0800 (PST)
Message-ID: <8d4f0df7-6173-4b44-abea-9ae7f5992bf8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:10:00 +0100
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
Subject: Re: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1axR6lUY2C4v
 q7SuKevljny8GU1AtjJ+8/5czWkdpsVQR1PYPqJ3H5yRv2yqu+tacORsR7iJIXmUKYv502j9Fmn
 2rpeHjkTSfoc3U1iIt1kH979Rwdsg3k=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21584f cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=LSAq4bDrDtTXHLkA6dQA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: 1kUfJHrT9bxEt9Z5xgbmJRpD--pqkQDl
X-Proofpoint-GUID: 1kUfJHrT9bxEt9Z5xgbmJRpD--pqkQDl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0zpHe9JLWYVD
 vqfx1u6zwlrtD/3Qsgi5tabgrGxB6E90+hWki9C9q3foc320ONb78ec71gLfpP3013pQuchE+s4
 K9xel8bi2rO9O/k+z60NHixLJZkHk5g8B3C2lilArhNKTCF9E4rjqbTggls2F9t7xbV5MP681u3
 seppOMzDNxF9yddiySCBCT3VwIh/m3vqAilWZGdnpQBalXMAWh6bSHWC6idJaik70sWzB9cu4O8
 7t6TfhpvgcegwS7TYKkljS00yChverfuuZNnNjYlP+fIxkMxBJGpJ+trxQuhFKKBSGDXtO//zOB
 69M5uNjYHPOZzxWc4BLjUqEYWyW+Gcou9TJniHzZBBFmzQeklM0Uc7X4sxy5RhVJxDSWFGWRM5f
 1Y20pVVxk7UMfzIV5S4z+zndeQZLgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the secure firmware name property and enable GPU support on
> Maili MTP device.
> 
> Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
