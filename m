Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851585;
	b=se7/+Y61M2hNNLgK5q7xdEztcfY3W7OuC/PUnbyOVIAxSd5cze2DELbLXbDljTkqNT/X
	 6NWHs7pWV8Bz7U0LP9RGRf41gWX1KQA4JL3EAzQfMYxosVVH0uV8FN41jkH79ySNBRfIa
	 KCk/sy7oejAc8doTTjX8A2JL8KNXjGR+rw9bgcONmXePAStbswadQRfSBFWsGJ1bYmvMz
	 ptzcWaf7GZpex43PIfGlDPeOtoavNT8dMjQfsaE6F0pH1dMRzM0s2+eQ9GHwWuCrVJv+r
	 uE6VdVynX9yTc+1tzn12960glruVT8jEVpPhomdIjzLZ4R+n/NBRpeeSravRo/eYHpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
	b=EKuBoZwe9s5ke1PXIlvBmcH3MhUu9DarYRnr6ZyTG6hDs27em5uIlkyptheP2PmI0mTy
	 v354yHpqNin6y1S0xey0FRP3Fl6+HFLRDzXT5HhsD9BHpST6urenMoDY4ulgJVlbkPAT0
	 GY2Ar+TncgOytdjGkUxVny/tG1kCUI6EtQn00U1twPE0tR5nxi7o49cpD4FRt0tRGpaOS
	 6lt+1mAin7vBIxoMWwBOJafi0qGMklm5zV39HBAQyK5fCfG4CvTeGCPnUIYK+m6UzNf5U
	 7VT07wp6Qw+JCWIz6A38IRbRj7cbZhvxCy07S4AKoq1dxBBXASt1m7n3tJIU5vvzqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Um7tNtV9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCmAtl7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FAD606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Um7tNtV9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCmAtl7l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLAlYsW246957
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=; b=Um7tNtV9YCxIHUHD
	cjGtgtbXfwIZ08K3UQmI3yUIRNF8swzAAedztOCRF5xlr8Gl9pieJYWYlY8HZQSq
	6SyNVePTEdWg9a7Ni+ul4emFy/J2Ve0TzsZzBJseW4QdS/tTmot7N8+R2HMvXoYU
	z50y9nZqNJnEKJNpeYPxOJ9KY5KNYJQ7K/7aYYKhIGjY7gS2OO2Wx0bziUlZcxBk
	ZZKi8OHFL4nUbZ1+NsRQ4+GCcua380AWX3eWmKecCYjZ/Z67CsdNCIufgaeZo1Qf
	Qp+/zb4j7YZwYExQ7PRM0caMDb4khLVmyN7x/9HAR5YFRJqnUdwS4UfG4NofeufV
	nLEydg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu031e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92474620ecdso1157406d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851583; x=1798456383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
        b=bCmAtl7lbryJ9NtTVLNXiGBFTuuXHoL1hfI82Ypcq7+iVqntp68F+lMoxNq4OSBVB/
         KO2PFE4O3aSnZZE5fUmjq8sjlTO4vuuEKFW1m9bIjRe+1QjqyFoE3Jh5Xcgx19Sge/Xj
         rtbZxdMqQfpp/FRZIw9TL2yPySr3nsbFZ26D9I+gkbCUJRny4KWVbEvdFt1r+0SjM0yz
         JsSdU4vqfp8fygNNlL1TnXjTNKxWqOpOqQyAQO7+hGaKkzan7t9qLoEfq5//4G9O4m3K
         yE9nh4/xc0Y5JMKrWYsIrEbNGDzLjwsBXHuVU488dgaD/0ALZ1TVexdK0fbqAUWjzE35
         o2Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851583; x=1798456383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
        b=J14dCJ4f88icrT4lv9U+m1m9edjT10214yI6hBT+Hlzf7f9I1D7HVonjp6SPZOqjoN
         7sW+U08uoEI19+NELTZ0WpV+964WPVvCEeOUz9NVnbt/vLqGxGn89aXwV4N5cav94c2B
         vFSuYcfnK7KYyFZZBjsfC9Yi8kfHAz4nV5tjanLfb8C6Ur3DpQkyJIOv1EJo4NULb4PX
         ATokamuKU0Z5VqSahN98H4Jx0CXkJUa21u3vWSS3lDQBQM+XTGx+lV0QJIZPMT/3kvOX
         /HYooi4yQcz75ltNrys2F2ZJP8YmoFP4MYZZOgY4MOpCMgWcLKbVzJ8iZV0xU3Vmmfc8
         ZEMQ==
X-Gm-Message-State: AB4q+uGcFclpfNVyR+caltVvYxcwt16sUPrpx8ygS1kZpwhSaM0sIbuB
	9WHSXnX8ao24hoVjymYKV/qG4jDUzAEPmvZRPL5z2I4wB3G6Gr8W0Q66301Euw8HTdk9a8aJvla
	3qn7iuAWaLqdybTg2KKh6Qy4el+C7cBcT11273iJs7AncIMgC5BSnSB88VHPuuLhHomdY
X-Gm-Gg: AZFdTZcFCMEPi8Mb5UQOA1z7Y/3wZr5y8iRFdMo76xMdsC1TDjxHfl9x38vUZEsJXhm
	5rAEecZ2lv9oWYsf5MxoJXzS3dE8PcNqxR94VolOQI6aiZj7VGExp5Iw2uQ3lxQ6G36FRv1RGVn
	3cWwumH/IFNcftR+dLgugkfVTl9TJCfwX6PByZgnNi+EouPPdhMVuPoK8Qw7ytw9HOgCkjdW4gV
	F7HGvE3fl+cpEHyeu8ncAsmc53NV3N8IFAkwTMcT8fx04fA6R6VBde5OxsLR+IU1jarZ0F5Wo2n
	HZYRKqnbcN3YEDkzof8ANvIavcwNwHpdVy8AhW5I/ma89B1Ovh+Ll0BmGk/FMtJiQpXjIjs1KrW
	qHL9XHdGUajGEOvOW+zGRZtbnb7Gxs4BwKLQwWaq4RmaEDUHmomvaVAqJzD78JItBFIxZFSDRH3
	slehcsRg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96366891cf.1.1797851582850;
        Mon, 21 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96366501cf.1.1797851582420;
        Mon, 21 Dec 2026 03:13:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm164948066b.6.2026.12.21.03.12.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:13:01 -0800 (PST)
Message-ID: <5c3ba75a-f1c7-41d4-9085-7b36be714d81@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:12:58 +0100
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
Subject: Re: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX1nMz1tdJ2tGC
 BiYAle11iq3EyQGDbPFXAjpnBRxtudN3OCUeKaDLqRXGU5mHc1bnwgfR7DJXXWitya7k9cm4jKd
 /qHUIBmiVTQBanhOHmPVj0PEc4t832617yRWQeCX3jBNO4ki0iwbmvue4YeGU/+JEti4L4npa7F
 11xiRJgKlTNYHI3gaJgWLEEQSq8IT5w5tq2/kl67cEVLKydHcSFZi6sC8IkmWX6lAbeFbBV//+t
 5TmPZRcAh+II02c2eIxf6yDABlbT+ZLP9oaFt1zVKYOuqBnDYFD6/BhjnrpvfNvzBZmoSN2bm9p
 gRikiq7cGQkFpYz+A7Ot9lga5ZVXGdKSxlZxucLcRzjQEG6iaIHzSkfTZUIuzGS7pujxDRJFhlI
 /TRdnn9H7kyCN0uaqPcuoi4G06A4yE6Woz3haSk7D3REvJUnUOCUDS2CyMZngmb74kT6P9fpNB9
 zyQ4y+jmM813b6l4Czw==
X-Proofpoint-ORIG-GUID: gCTPPfPR_dy29WjMesNgH9G0w4ANzfGL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXw0csHrTXSbkX
 XDhV34JARmMtkwf0sTbntf0lbW1fqZlojhldF4sWEeSX89BcPkxtPw9p3W8s7K0yZCt5WFJ+vq/
 /Xrsg4X6Nzm1Nmrl3ayQLSs8Bvcc700=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2909bf cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0BiEyQwpd4GhQSvdZ9gA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: gCTPPfPR_dy29WjMesNgH9G0w4ANzfGL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. The panel is freed while dp->next_bridge still points at
> it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action. That action runs
> after .remove, while the panel removal may still do AUX transfers and
> runtime resumes the DP device. So keep what those paths use until
> devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
> and its mutex, and stop clearing drvdata in .remove, which the runtime
> PM callbacks need. The driver core clears drvdata after devres anyway.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is still not fully happy with this one

Konrad
