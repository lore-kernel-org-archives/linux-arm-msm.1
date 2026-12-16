Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432873;
	b=vCzjqbH41jvkNZuP5IfZtFax/OYJ0h+PASqdlLxMICsrTCzGIOwfusIblYpDsRJJD4xZ
	 H1K4DhPqvFcIcOqGMa8p/x8al1Zu0oRmwjHbdO9pGYpzj9W17+DlkgByqB8aqZXq4eHGq
	 5ot2YRX30pHBxprtss4MbLzE/hOZWCris0cpQDMmf1xGByXzQ2oE5NtS2nLh6gITiNoXb
	 Wt1bEEDByPjDv0ZSgnkT/FTayn3RTIY0W/7iKkprcLMzgC5C/lKYaRXb4e8v7hGVGXrKc
	 B3Wq3NoB2Ig7hNh5nTj0r0K7KYv+oGwYHfyR3aPo1eKYOgIfdzvdXU4ba9tpZIebsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
	b=tR3h59i1nVv7vg0JDTk1o5t/OY86iFtIalfZigwcDQ6pxkGdElkNTxVE6xAL+73C9xrH
	 EIqTzpcBM3Q6gPEvvGB7cYVHsp3jYQ1h+UFwsRDx+wUyvWxzfhR+hNAnXZbKMaJWKmi9T
	 zUBEDl4EaAroxucK8Yy+BRmIg7jR5r49XAGJfYeFcVZ3j/CbwkKePcYjN84CoPSj7gOY1
	 K8HhDBLM8Ct8cTmq04UwPWy0ZaPSLuv60ADYe+guOjeCUOSlArK1Hq1vPGFWEq0qapp4a
	 RdmXLcAl+QW5xDwfqZNZyFyIyNQ4wlKlGqzsXJCNpfanMb+ckA07l9xZOp01CzugqJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fSb8JBKq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEFlzF36;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE26606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE26606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fSb8JBKq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEFlzF36
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbQAS2030978
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=; b=fSb8JBKqa4FaCCk2
	aoCPzotCyI8+qvkycchiUgQPVBYpeqfZK+unH3wZh42/A4eNxCbhZYH0D80XNHmr
	pwfO9LBayyGHeOpTSEwweIlopNZ4wJ/ao2EScFk8RlhVi8aCgaI/ZvCrjBNX8P4U
	8tAAiqHsT/7XVShlRUMLJ65TpXz3F/0F6B13Rh8VIKLO9YmswuFHHMgbQACT3Z8D
	VLn8hlBBHJrwkSeJTOHauvwx5EuWLG5ib0E8eV6ORq5NjbBqSorFT04p4r71ZLP7
	JxN+xYggPQPqNNYh3EGjWr5V7awHcUIBzw6SbdEc0aoYjAIfZTdutG6chzgLwA0T
	NuQGUA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjym6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:54:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c4b74fe36so30723385a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432871; x=1798037671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
        b=aEFlzF367xmRMkr4PtbTDjfAsZU4luLgoRWkiQhE8Zs3hWy8KczdlB0TkczLMciPfg
         8hpKVS2+29L1kFIInT/D4LR1fWd3GQfS5S6vxsBcIiOEOiF27v1/tShPibHuNh5+HrcX
         mIgH7VNQ9vgXK+jfZolM91TBogatJ0xu43RVlOcAuNrdPy/oyRSrjoLJTV+cOtK3+85e
         9tk5LeTF9ipLj7ZCn62TRqUiaYmg1NcWrn0tUtL52pHIBOK0Pql+mwNEJzIf0ZzPToT9
         GoP2MsuTN0lz7HkWNJXKg/nxGQgUOfqqcfIJifGXHw+NPM7p5Y7BsWUVtd0qc/EVYAZZ
         I6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432871; x=1798037671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
        b=DY6sTQkk5p8AW1zdNan6koNml347ewvvLABpBhHkF4SitwIzLWI1L5Pz1zkG5PQely
         3n9EnKOtDuRzQowr8PWtxSZIZEGpI7MJ1f5MfUxDFQNJzpRl3hL67Duw1+TzGYc35bac
         oTTiSQ8Zyw492f8e8sVhkBH+6Phz9kpvSkXzCUEd1V9Ho2ju9HjSiHYdq0RQd3Fmi4Xl
         oiOP0PzP8OlP/NrQyE3iD/Qkc0g5MKKvr713kiJsxh9ift5Lhvi8HMj1kP1n07EUIEXb
         oa9eL3uu1Kw2n81xPRx/fOAX8utfkZrpfHxSCi7sZqAK58MIsRpnZVzVAgw10vKkQrrf
         Z1bg==
X-Forwarded-Encrypted: i=1; AL+hErE70kiVGerkaLRjZsOLY5zqOLDqhHrKu8GL2MxYqHv4fOip3Yr1dCTLQE6kG8DlkC49E71N8adzZfglsphz@vger.kernel.org
X-Gm-Message-State: AB4q+uGBiWg60zNMF1t1iJoiQtJbDfe4NhzuTVD2uGPhqT4zHv9Ago2D
	5UcInCeRb4bl2Uybf8hZb1nYN9VUxLef6FtsLgq0/bNcj3NlNJ+Q+gVH4dpP6WqXfFK8qGJ5iRx
	0OcqSdLaTy56i9DxTkMVjqbpQf+hdHA98WkA0tZlSFojR0s5+2/S08jPPLh13bn/CChAa
X-Gm-Gg: AZFdTZcQzZwlFZWk6spFf8A4yr/643GpfP+RtAiWlz71bJSOT/sWPosMmYkiN3J4k6+
	nhGRN6oPoXnEFFLeFa0v/mlPO8opNMVZQibOw3fvX6EPnVQc78O27MyeMDno/FiYa83xnn5wyGp
	toFHNmv3qJNWg57oPLkFz15tJdFQep+FHPds+eUhkaik8R9sWQ1sbROXdHs9fLo0rOkLEV5UwZ3
	Dy7CEmrHi4rovsbZKtZet2RemQ1HxcuaoSIVSmNephTC2Di44I5kAlJQFxAM5GQo+NL8VKxhbJE
	XFNswMmf/4yMeTwqtESOYl9322Xs63tD457NX5Aw32mBQCMDLop4ImMQ+2WOzbZEvEfV3SPNqFH
	F1CeAX9ZnKhldehJoQonBMDwt75ozcID9cY0Sx/cD63t8g6X6oK6ZfWRTtOX6Iod45gfnaTS7Dz
	AwdiLlcw==
X-Received: by 2002:a05:620a:2406:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94d45546220mr467482485a.2.1797432870652;
        Wed, 16 Dec 2026 06:54:30 -0800 (PST)
X-Received: by 2002:a05:620a:2406:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94d45546220mr467479485a.2.1797432870181;
        Wed, 16 Dec 2026 06:54:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm1276559e87.28.2026.12.16.06.54.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:54:29 -0800 (PST)
Message-ID: <22af7ccd-9c2f-404a-a49b-a7362a094cfa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:54:24 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from
 smsm_parse_mbox()
To: Djebli Zakaria <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
 <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
 <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S-4uecS3pINedTx3zk0o_lrvxfIhPUT9
X-Proofpoint-ORIG-GUID: S-4uecS3pINedTx3zk0o_lrvxfIhPUT9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX+6rGkMkMHRfn
 bW0WczGe26CMpYFoM6xQAfXHCD2y1yzazl2VAQxypLzgUNdVaNt1WOOpMYQ+jJRrzeUWsisL8Ns
 kibcW3aOomyKC/tctniIZnV5gx5AFqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX1lC2QJhiSVPD
 Tde4EQIgX/2J1DrEFRGvINsn5lDe+jEsR22Nx6jOODYTaC6SlHVDLUISC2ywdLW8icBXxs+JboO
 kYfejQM8ZCcG1jy4IrlALNddKQlZfgBhYVROUQFMg3CSBZKmSu/Z1QyS5lLiQmr7Q3F/2+OK/qZ
 R5vbpNkRc+uN0DjALeRHXzt1ckesG9CbCq8AVyxPog6TYAdG9FIP3z2V/JMM+C8Fy0cZHsmjtvQ
 4kATJAJD8DQND6l05EEOmpcbQVglsZB+MsUpRYyTTNsOX6WYsgOQkwLbABQ/XzAeteDC1OB0irq
 KcqMx5ReBG1uVtiHsgQvGBwLbnCcOSuubu+EyRcI8uDHggfDo06q8liPNJDAtiFMj4UrQ3B+kRq
 ybSQqWSrzkrvBneKOBQTfF5RuifaXvLfSAfyyuLdXq1RxEPM5C4KMqFsoQQksQRSXLMElk/gt3Z
 mwuizqt+CDBUcufu44g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22a627 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=-JOVYErtZKmUE4GZBK0A:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059

On 12/9/26 8:06 PM, Djebli Zakaria wrote:
>> https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com/
> 
> 
> Thanks for the pointer. Alexandre's v2 series only updates smsm_parse_mbox() to use mbox_request_channel_optional() (returning -ENOENT for NULL entries while still returning PTR_ERR() for real errors). It does not touch qcom_smsm_probe() ?
> 
> When mboxes is sparse (e.g. <0>, <&apcs1 13>, ...), fw_devlink still skips creating the supplier link, so smsm_parse_mbox() can return -EPROBE_DEFER for the non-empty entries even with mbox_request_channel_optional(). qcom_smsm_probe() then falls through to smsm_parse_ipc(), which returns 0 when no qcom,ipc-%d property is present and silently drops the deferral.
> 
> The two changes touch different functions and apply cleanly together; I am happy to rebase on top of Alexandre's v2 once it lands if you prefer.

right

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
