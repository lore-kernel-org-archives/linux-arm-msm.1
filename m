Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874648;
	b=M0qPVdWIOIAMpUKQp9/hkTfV2j1pEQLXqYYj2KQAMS08n5cWhlvluUYjvxdW/hxgDC/E
	 P3Rz+u0enEqM5fFRaQ43FPAR6WiEajceepuqvlKjdyMwtSgqJmE7io3gzGTh74BN0kZ61
	 Lv7z8iA5/UIgUhua+cTxl21FVdGuz855NeNuKCq3DDCb8wqzQbeqIcWLbbQluCbG3Zglb
	 DmS3OzdlJT24aO/LXFIW02BgNaBni7Z1/hPdxAKgO/u9c5ve4xZjF/89UPCfIlaaBsQYT
	 R/XGtRM13agvJ3NGKFovjAt1D87TOijn/m7VoR78at66c+eGUAh4Yz6qppFr3dftvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
	b=GK+KNWAz0wjnnMyIhmYBjEM6GZb8n4MJDmaKP0hc3zC3ETNGP5wAnR4z890190laa7M2
	 ppugUjMJcTqajGzIlcRmB6bJSd9JAtWtD4wBOoueod2KzBEyO36byfQBNTgt5vqU5Bk25
	 MkiJ9Cx+asDUWQmbJzO7XU4lr+HHldWxJglAMY2IBrQWewNk7KfkVFAf6owH1VW0uT7kI
	 jqsfEan/UvA/A37bXMcZ4lOZJeBcFsOZteuGFx/5BaH9+QhPpHmq2Re3EKSPQzKQIMXa8
	 rsfI+hl7666VmyzlHCTc0lpQHoKghRFooHrIsBNMfQXHkzty3C5hj2c5ilBY/4xX3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DsLng+u3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B124160B27DE
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B124160B27DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DsLng+u3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRSL9405786
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=; b=dtfI+lmWY8ZL0cry
	Ghi0Q9htPsB3jnr0BhdLPoFjCjvae2OqwU/2ymFtzeQc/h7/GAPgUYfnDyX+htA1
	hEBFUAPSKHMcWg/QMrUvChN4UCCbaA2JKR2AMsbfDHKUBudlKM/zlUncAhb2fBva
	fxLkvFFpBwAFnKEXlCZ8bM/hYXvLu4fo9Nk1A5U4FiNfgwSbz2K37kWeMho7kFPP
	AfS/62xs5zaF9akLi1C7CJ6NHNb74xMVpTQnqhkb+wHzr5uMSEwDnLgjiPTswgeq
	mZftoEBT1MUNk2EsjabCx17JXx46ij6qCAg+FMwlck7zOe2W1vI7/yTuSApTNEjX
	ZgH34A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6td8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f75b246980so2519525ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874646; x=1798479446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=DsLng+u3dtXPeXeAsQsWqyUX7bQkEcidQGY2XmWKLtHVEsZjw2qNUT64j9CYyoYZhP
         HzlyG/SFiwnuDvapElycF5uKKYahCgnl1IINsnJPw0BgonbhmY9iMUa8R0f3scOanJ5a
         ivvZgFod676tx5lpRLrJ8aQKEwQK/Mf/nD4N2NnBYT7JzdhKod7HsO8bm1ntH9/YPtPk
         vkSJ3Gyd6roUGw/A2jScP916jUsFZrkjI4oFTt3bWD0BILGBctVeO/FVL2IarnUA4wH6
         D7n8qnqtGmyUDCSg/M8CNIoHjzNFoZWrE0MDfWfGtXye00MSJO7lA/CJLp78DSyncANn
         H5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874646; x=1798479446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=IZ7Pz3Vbgx/yFVF1ujJfO1nAC5rSTjALj7qASGROACyqPH2xETeh0p55od3hm73LBs
         OhdqHqXQG0we3ElgZVSXfCd41cPfwliS4bbUYYmUiy6jK8aV9AHQIIsCSgofl/a017eQ
         33iHh7DHeQ7kpfGACcoLK1YB5oHpNSoVD0NssvrBK+XFP2wU81b3lF4pJSOZl5Lf9phc
         u/J1yJSJYgLqpq8EuSEkFfUfQStUkrx8o8QnEzNtRuwzxO9MATuxuQBBSnInyf0ChU+I
         cova8nEJpE8itiU91eHsPbwPOYtQFJDq9l9mWyV1P7ndWxXFBuMLF6XQdJLAtJtoDRFN
         g+Fw==
X-Forwarded-Encrypted: i=1; AL+hErFyQAwuvzChs7oJ8MiyGsIa0Ro8Y/ihtlTgSgTtCKkt4CjIJ2qOlZj8pcZEO4T/wiv2AHSoAwEMTc0VmqKh@vger.kernel.org
X-Gm-Message-State: AB4q+uGqtuvLjdTwM/OCfZ/I0Hp+FEBz36wnmSSllWdF+Hjjtw+4G/Gj
	d7HhJfJGXsAu7rtK1ms+e69JUuKLxnovaz2ywxJ02pgqVo3nMWiQSJ+h2aoUNRMDPKFVjFzRn0Y
	Mxi4cb1HgpVP1kFsqvaWjxBkx5J9Yu8J+4LcwnYvb61cCVo7dhX/Up9NMUga42ZG2pIHc
X-Gm-Gg: AZFdTZfOepvNunP9eDKv7id3/AoZrTbZf1YC6PDWOSbKkkDBssVm7upXOipG3nDQnmi
	DTnk7DsH0Hekngv/ciQnGIUqo34Oq/NGmSIZDBFu5QbKXBd0nHhGvKyyzMkPm9pcbUStaszt7Xo
	w7SZJiMqDVJ+EjWB+SdoH1RkQ/KYE0usvy9Pc+koBlWC/11f8eKEh+is+NVawMZaUbA0+Ln9Z3f
	/s106IswA08ihHpD0ZvXCEorv8sEKVqr/AbYJhMmtzge26VWf6O++cHhfuwHCCejbkEWfemjJdS
	WVJk/nPVHCfHAPSN1jD3+RjXsIpxS4iHRxwVVqslrIqPzuoKe7hWnxQ0xSAh20cPn8jkmvm8kHw
	poZwZUqCos+r2Z5MTPFAMQx7zxYU49HeNIkH97HrOKpBGJoDaC1MbA/1pxbuAzrRJU3DgkDXmQh
	TNiLo0BfGIMe6i
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3692035ad.22.1797874645531;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3691825ad.22.1797874645000;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
Received: from [192.168.0.3] ([183.83.139.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm51208925ad.0.2026.12.21.09.37.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:37:24 -0800 (PST)
Message-ID: <d49db4c4-3de8-4ab4-9f8e-cdca61fba1e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:07:18 +0530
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
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
 <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX3prqTmWtzbX7
 yjw4bJD5gsz4mKbZQFZrnXs4+9zQyZjYng2M7TMKq9ypN7cJYJTEIBBqMrqoUQ+q8HFo4kMUsJL
 oB5FMORDNshZDCbaWxSu35ZGMAiUZrs=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2963d6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=aiMV9DSWfJWmi0JvkpZIlw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VeEq6VHES1BVyvH2O-YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: kOsNXZ7cu8XmIgAi8863BFqkPU96JlEp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXw50liWwmSk3R
 gHNG1fwDx6cmB12COmzKZqIivG58HAmAFxxde/t8vVY8v/Tj9Rb1+BbddWArqaBaPljrHACQe/9
 RJsuvN4jQDU7not8LivybhQIvLoP5O7eMDs6B+jmql7d+pru9BqsJdbYEH8RCy+xJlFvC1jyJU8
 mC0D9iP4UyUtFEe8aOwvNGUm7Xis1P5AKCkUwFlZ6JaVG8+No9SMqxyxFmXeDT2l3pbmacp7/tJ
 uULHFS8YVLwXLKobf3y2/8G+h/NTHnUG1jfP3kgU+6Ycm4+hCLIH5QeA1R2cAHDl8m+eOIrf3om
 iIMZrscvnLBSnS5VFDwzRYRZS9dw6qGJ56iCIyE6LeteLSBf307X8zXnuB6Ofygu6F2SJYOO8pN
 AC0zssrVgTfpOsdevM30VHHGhN5h7+17sQSZ/pG3d4aAYqyBMfkhdN5sKdNvSdkpTFCS9CWVlBs
 1uGiXNVZXdBPB0CZf4g==
X-Proofpoint-GUID: kOsNXZ7cu8XmIgAi8863BFqkPU96JlEp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

On 21-12-2026 21:11, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
>> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
>> a non-secure SPI channel from the kernel. Arm's Base Boot Security
>> Requirements (BBSR) v1.4 require that access to go through TrustZone
>> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
>> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
>> Execution Environment (QTEE), which talks to the dTPM (or implements an
>> fTPM) on the kernel's behalf.
>>
>> This series adds a kernel driver for that TA, built on the QCOMTEE
>> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
>> QTEE services.
>>
>> This patch series functionally depends on below(first 5 changes specially)
>> for qtee service discovery.
>> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Please mention, does it work with the standard WP firmware? Would it
> work on the COTS Glymur laptops?
This series is based on qcomtee mink-ipc based communication and not for
COTS glymur laptops(which is qseecom based). This is something I am
going to work and will post series by end of next month probably.
I think we had offline discussion also on this and to support TPM on
COTS glymur is in my radar :)

-- 
Regards
Kuldeep

